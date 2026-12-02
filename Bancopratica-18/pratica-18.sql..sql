USE lanchonete;

-- ============================================================================
-- Partes 2: Trigger de Baixa e Validação de Estoque (com bloqueio)
-- ============================================================================
DROP TRIGGER IF EXISTS tg_item_baixa_estoque;

DELIMITER //
CREATE TRIGGER tg_item_baixa_estoque BEFORE INSERT ON item_pedido
FOR EACH ROW
BEGIN
  DECLARE v_unidade INT;
  DECLARE v_estoque_atual DECIMAL(10,2);

  -- Recupera a unidade do pedido
  SELECT unidade_codigo INTO v_unidade
  FROM pedido
  WHERE numero = NEW.pedido_numero;

  -- Recupera a quantidade disponível no estoque
  SELECT quantidade INTO v_estoque_atual
  FROM estoque
  WHERE produto_codigo = NEW.produto_codigo
    AND unidade_codigo = v_unidade;

  -- Validações de segurança antes de permitir o insert
  IF v_estoque_atual IS NULL THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Erro: Produto não encontrado no estoque para a unidade deste pedido.';
  ELSEIF v_estoque_atual < NEW.quantidade THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Erro: Quantidade solicitada é maior do que o estoque disponível.';
  ELSE
    -- Realiza a baixa no estoque
    UPDATE estoque 
    SET quantidade = quantidade - NEW.quantidade
    WHERE produto_codigo = NEW.produto_codigo
      AND unidade_codigo = v_unidade;
  END IF;
END //
DELIMITER ;

-- ============================================================================
-- Parte 3: Trigger de Log com Comparação Nulo-Segura
-- ============================================================================
DROP TRIGGER IF EXISTS tg_produto_preco;

DELIMITER //
CREATE TRIGGER tg_produto_preco AFTER UPDATE ON produto
FOR EACH ROW
BEGIN
  -- Grava no log apenas se houver alteração real no preço (trata nulos com <=>)
  IF NOT (OLD.preco_tabela <=> NEW.preco_tabela) THEN
    INSERT INTO log_preco_produto (
      produto_codigo, 
      preco_antigo, 
      preco_novo, 
      alterado_em, 
      usuario
    )
    VALUES (
      NEW.codigo, 
      OLD.preco_tabela, 
      NEW.preco_tabela, 
      NOW(), 
      USER()
    );
  END IF;
END //
DELIMITER ;