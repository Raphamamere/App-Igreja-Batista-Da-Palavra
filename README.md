# Igreja Batista da Palavra — App (Protótipo Flutter)

Protótipo de aplicação em Flutter para a **Igreja Batista da Palavra** (*"Há uma Igreja em minha vida"*), focado na visualização web para apresentação à liderança e estrutura base para evolução mobile e integração com base de dados.

## Identidade Visual e Informações Oficiais
* **Cores principais:** Azul-petróleo (`#0F3D5E`) e verde-azulado (`#3E7C7E`), com símbolo personalizado de livro aberto e cruz.
* **Agenda regular:**
  * **Domingo — 09h00:** EBD (Escola Bíblica Dominical)
  * **Domingo — 10h30:** Culto de Domingo
  * **Quarta-feira — 20h00:** Estudo Bíblico
* **Contacto e localização:**
  * **WhatsApp:** `+55 11 99666-6871`
  * **E-mail:** `contato@ibpalavra.com.br`
  * **Endereço:** Rua Turiassu, 734 — Perdizes, São Paulo/SP
* **Canais oficiais:**
  * **Instagram:** [@batistadapalavra](https://www.instagram.com/batistadapalavra)
  * **YouTube:** [@igrejabatistadapalavra](https://www.youtube.com/@igrejabatistadapalavra)
  * **Spotify (Louvor):** [Artista no Spotify](https://open.spotify.com/intl-pt/artist/7vheLFPM4g9go1SIg60hob?si=Pb6SsaEsQpuSUkiS0oEFGQ&nd=1&dlsi=8f230c24a1884ae1)
  * **Spotify (Podcast):** [Podcast no Spotify](https://open.spotify.com/show/7nHM4QlDz9zwsYSN6lWkiL?si=-D_CM9syRz2Fp1c6CB-eAg&nd=1&dlsi=3774cd77a5994298)
  * **Apple Music:** [Igreja Batista da Palavra no Apple Music](https://music.apple.com/us/artist/igreja-batista-da-palavra/1663110437)

## Funcionalidades Incluídas no Protótipo
* **Início:** destaque do Culto de Domingo, atalho para programação, cadastro de criança na sala infantil, atalhos para Cultos, Podcast, Louvor/Redes Oficiais e bloco de contacto/endereço.
* **Cadastro de Criança (Sala do Ministério Infantil):** registo de nome da criança, idade, pais/responsáveis, telefone e observações (alergias, doenças, cuidados).
* **Agenda e Avisos:** horários semanais, avisos principais e acesso rápido às redes.
* **Diretório de Membros e Visitantes:** consulta/pesquisa de membros e registo de visitantes.
* **Achados e Perdidos:** listagem de itens encontrados.
* **Ministérios e Escalas:** Presbitério (Escala da EBD), Diaconia (Escala do Domingo), Louvor (Escala do Louvor + links musicais), Infantil (Escala de Aula do Infantil), Homens da Palavra, Mulheres e Jovens.
* **Inscrições:** formulário para membresia e ministérios.
* **Indicações de Leitura e Finanças:** sugestões de livros, acompanhamento de meta de ofertas e chave Pix.

## Estado Atual e Publicação (GitHub Pages)
* Este projeto encontra-se em fase de **protótipo** com dados locais em memória (sem persistência em nuvem após recarregar a página).
* A publicação automática para web está configurada via **GitHub Actions** em `.github/workflows/deploy-pages.yml` a partir da branch `main`.

## Próximos Passos Planeados
1. Validar o fluxo e os textos com a liderança da igreja.
2. Integrar um backend (como Firebase ou Supabase) para persistência real de escalas, inscrições, visitantes e registos.
3. Preparar empacotamento e publicação para Android e iOS.
