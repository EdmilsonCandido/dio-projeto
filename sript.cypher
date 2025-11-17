// -----------------------------
// 1) Cria gêneros compartilhados
// -----------------------------
MERGE (g_acao:Genre {name: 'Acao'})
MERGE (g_terror:Genre {name: 'Terror'})

// --------------------------------------------
// 2) Lista de usuários (nomes conforme imagem)
// --------------------------------------------
WITH [
  'Maria', 'Eduardo', 'Renato', 'Endel', 'Bruno',
  'Diogo', 'Wesley', 'Pedro', 'Joao', 'Eron'
] AS usuarios

// -------------------------------------------------------------
// 3) Para cada usuário: criar User, Movie, Series, Actor, Director
//    e relacionamentos conforme o diagrama da imagem
// -------------------------------------------------------------
UNWIND usuarios AS nome
// criar nó do usuário
MERGE (u:User {name: nome})

// criar um Movie e relacionar ao usuário
CREATE (m:Movie {
  id: 'movie_' + nome,
  title: ''          // em branco para preencher depois
})
CREATE (u)-[:ASSISTIU]->(m)

// criar a relação do Movie para o gênero Ação (ACAO)
WITH u, m, nome
MATCH (g_acao:Genre {name: 'Acao'})
CREATE (m)-[:ACAO]->(g_acao)

// criar um Series (Série) e relacionar ao usuário
CREATE (s:Series {
  id: 'series_' + nome,
  title: ''          // em branco para preencher depois
})
CREATE (u)-[:ASSISTIU]->(s)

// criar a relação do Series para o gênero Terror (TERROR)
WITH u, m, s, nome
MATCH (g_terror:Genre {name: 'Terror'})
CREATE (s)-[:TERROR]->(g_terror)

// criar Actor e Director associados ao gênero Ação (para este usuário)
// nomes de atores/diretores são genéricos e exclusivos por usuário
WITH u, m, s, nome, g_acao, g_terror
CREATE (actor_acao:Actor {name: 'Actor_Acao_' + nome})
CREATE (director_acao:Director {name: 'Director_Acao_' + nome})
CREATE (g_acao)-[:ATUOU]->(actor_acao)
CREATE (g_acao)-[:DIRIGIU]->(director_acao)

// criar Actor e Director associados ao gênero Terror (para este usuário)
CREATE (actor_terror:Actor {name: 'Actor_Terror_' + nome})
CREATE (director_terror:Director {name: 'Director_Terror_' + nome})
CREATE (g_terror)-[:ATUOU]->(actor_terror)
CREATE (g_terror)-[:DIRIGIU]->(director_terror)

// Opcional: manter referências para próximo UNWIND passo (não necessário, mas limpo)
RETURN nome
