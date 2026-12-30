# As páginas das saídas da fixture `saidas`, que só traz o registro: o `open --local` exige o arquivo no disco.
for id in orquestracao-plano-demo orquestracao-plano-demo-team proposta-demo-12; do
  mkdir -p "data/minos/$id"
  printf '<!doctype html>\n' >"data/minos/$id/index.html"
done
