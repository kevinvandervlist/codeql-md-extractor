private import codeql.md.ast.internal.AstNode

module Document {
  class Title extends TAstNode {
    Title(MD::AstNode node) { this = node }

   }

  string toString() { result = "Title" }
}
