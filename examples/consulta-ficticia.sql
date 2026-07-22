-- Entidades e regras totalmente fictícias.
SELECT
    p.participante_demo_id,
    c.ciclo_demo_id,
    SUM(l.pontos_demo) AS score_total
FROM participante_demonstracao p
JOIN lancamento_demonstracao l
  ON l.participante_demo_id = p.participante_demo_id
JOIN ciclo_demonstracao c
  ON c.ciclo_demo_id = l.ciclo_demo_id
WHERE c.status_demo = 'ATIVO'
GROUP BY p.participante_demo_id, c.ciclo_demo_id;

