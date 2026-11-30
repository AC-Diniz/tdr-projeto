#' Localiza o arquivo de dados brutos do pacote
#' Retorna o caminho de um arquivo em `inst/extdata/` por meio de system.file

#' @param arquivo Adiciona o nome do arquivo (por exemplo, `"cadastro.csv"`)
#'
#' @returns Caminho do arquivo como string.
#' @export
#'
#' @examples
#' caminho_extdata("cadastro.csv")

caminho_extdata <- function(arquivo) {
  if (!is.character(arquivo) || length(arquivo) != 1L || is.na(arquivo) || !nzchar(arquivo)) {
    rlang::abort(
      message = "`arquivo` deve ser uma string nao vazia.",
      class = "internacoes_erro_argumento_arquivo"
    )
  }

  pkg <- utils::packageName()
  if (is.null(pkg) || !nzchar(pkg) || identical(pkg, "base")) {
    pkg <- "internacoes"
  }

  candidatos <- c(
    system.file("extdata", arquivo, package = pkg),
    file.path("inst/extdata", arquivo)
  )

  candidatos <- candidatos[nzchar(candidatos) & file.exists(candidatos)]

  if (length(candidatos) == 0L) {
    rlang::abort(
      message = paste0("Arquivo nao encontrado em inst/extdata/: ", arquivo),
      class = "internacoes_erro_arquivo_inexistente"
    )
  }

  candidatos[[1L]]
}
