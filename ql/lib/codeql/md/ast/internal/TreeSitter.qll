/**
 * CodeQL library for MD
 * Automatically generated from the tree-sitter grammar; do not edit
 */

import codeql.Locations as L

/** Holds if the database is an overlay. */
overlay[local]
private predicate isOverlay() { databaseMetadata("isOverlay", "true") }

/** Holds if `loc` is in the `file` and is part of the overlay base database. */
overlay[local]
private predicate discardableLocation(@file file, @location_default loc) {
  not isOverlay() and locations_default(loc, file, _, _, _, _)
}

/** Holds if `loc` should be discarded, because it is part of the overlay base and is in a file that was also extracted as part of the overlay database. */
overlay[discard_entity]
private predicate discardLocation(@location_default loc) {
  exists(@file file, string path | files(file, path) |
    discardableLocation(file, loc) and overlayChangedFiles(path)
  )
}

// overlay[local]
module MD {
  /** The base class for all AST nodes */
  class AstNode extends @md_ast_node {
    /** Gets a string representation of this element. */
    string toString() { result = this.getAPrimaryQlClass() }

    /** Gets the location of this element. */
    final L::Location getLocation() { md_ast_node_location(this, result) }

    /** Gets the parent of this element. */
    final AstNode getParent() { md_ast_node_parent(this, result, _) }

    /** Gets the index of this node among the children of its parent. */
    final int getParentIndex() { md_ast_node_parent(this, _, result) }

    /** Gets a field or child node of this node. */
    AstNode getAFieldOrChild() { none() }

    /** Gets the name of the primary QL class for this element. */
    string getAPrimaryQlClass() { result = "???" }

    /** Gets a comma-separated list of the names of the primary CodeQL classes to which this element belongs. */
    string getPrimaryQlClasses() { result = concat(this.getAPrimaryQlClass(), ",") }
  }

  /** A token. */
  class Token extends @md_token, AstNode {
    /** Gets the value of this token. */
    final string getValue() { md_tokeninfo(this, _, result) }

    /** Gets a string representation of this element. */
    final override string toString() { result = this.getValue() }

    /** Gets the name of the primary QL class for this element. */
    override string getAPrimaryQlClass() { result = "Token" }
  }

  /** A reserved word. */
  class ReservedWord extends @md_reserved_word, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "ReservedWord" }
  }

  /** Gets the file containing the given `node`. */
  private @file getNodeFile(@md_ast_node node) {
    exists(@location_default loc | md_ast_node_location(node, loc) |
      locations_default(loc, result, _, _, _, _)
    )
  }

  /** Holds if `node` is in the `file` and is part of the overlay base database. */
  private predicate discardableAstNode(@file file, @md_ast_node node) {
    not isOverlay() and file = getNodeFile(node)
  }

  // /** Holds if `node` should be discarded, because it is part of the overlay base and is in a file that was also extracted as part of the overlay database. */
  // overlay[discard_entity]
  // private predicate discardAstNode(@md_ast_node node) {
  //   exists(@file file, string path | files(file, path) |
  //     discardableAstNode(file, node) and overlayChangedFiles(path)
  //   )
  // }
  /** A class representing `atx_h1_marker` tokens. */
  class AtxH1Marker extends @md_token_atx_h1_marker, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "AtxH1Marker" }
  }

  /** A class representing `atx_h2_marker` tokens. */
  class AtxH2Marker extends @md_token_atx_h2_marker, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "AtxH2Marker" }
  }

  /** A class representing `atx_h3_marker` tokens. */
  class AtxH3Marker extends @md_token_atx_h3_marker, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "AtxH3Marker" }
  }

  /** A class representing `atx_h4_marker` tokens. */
  class AtxH4Marker extends @md_token_atx_h4_marker, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "AtxH4Marker" }
  }

  /** A class representing `atx_h5_marker` tokens. */
  class AtxH5Marker extends @md_token_atx_h5_marker, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "AtxH5Marker" }
  }

  /** A class representing `atx_h6_marker` tokens. */
  class AtxH6Marker extends @md_token_atx_h6_marker, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "AtxH6Marker" }
  }

  /** A class representing `atx_heading` nodes. */
  class AtxHeading extends @md_atx_heading, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "AtxHeading" }

    /** Gets the node corresponding to the field `heading_content`. */
    final Inline getHeadingContent() { md_atx_heading_heading_content(this, result) }

    /** Gets the `i`th child of this node. */
    final AstNode getChild(int i) { md_atx_heading_child(this, i, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() {
      md_atx_heading_heading_content(this, result) or md_atx_heading_child(this, _, result)
    }
  }

  /** A class representing `backslash_escape` tokens. */
  class BackslashEscape extends @md_token_backslash_escape, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "BackslashEscape" }
  }

  /** A class representing `block_continuation` tokens. */
  class BlockContinuation extends @md_token_block_continuation, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "BlockContinuation" }
  }

  /** A class representing `block_quote` nodes. */
  class BlockQuote extends @md_block_quote, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "BlockQuote" }

    /** Gets the `i`th child of this node. */
    final AstNode getChild(int i) { md_block_quote_child(this, i, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() { md_block_quote_child(this, _, result) }
  }

  /** A class representing `block_quote_marker` tokens. */
  class BlockQuoteMarker extends @md_token_block_quote_marker, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "BlockQuoteMarker" }
  }

  /** A class representing `code_fence_content` nodes. */
  class CodeFenceContent extends @md_code_fence_content, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "CodeFenceContent" }

    /** Gets the `i`th child of this node. */
    final BlockContinuation getChild(int i) { md_code_fence_content_child(this, i, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() { md_code_fence_content_child(this, _, result) }
  }

  /** A class representing `document` nodes. */
  class Document extends @md_document, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "Document" }

    /** Gets the `i`th child of this node. */
    final AstNode getChild(int i) { md_document_child(this, i, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() { md_document_child(this, _, result) }
  }

  /** A class representing `entity_reference` tokens. */
  class EntityReference extends @md_token_entity_reference, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "EntityReference" }
  }

  /** A class representing `fenced_code_block` nodes. */
  class FencedCodeBlock extends @md_fenced_code_block, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "FencedCodeBlock" }

    /** Gets the `i`th child of this node. */
    final AstNode getChild(int i) { md_fenced_code_block_child(this, i, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() { md_fenced_code_block_child(this, _, result) }
  }

  /** A class representing `fenced_code_block_delimiter` tokens. */
  class FencedCodeBlockDelimiter extends @md_token_fenced_code_block_delimiter, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "FencedCodeBlockDelimiter" }
  }

  /** A class representing `html_block` nodes. */
  class HtmlBlock extends @md_html_block, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "HtmlBlock" }

    /** Gets the `i`th child of this node. */
    final BlockContinuation getChild(int i) { md_html_block_child(this, i, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() { md_html_block_child(this, _, result) }
  }

  /** A class representing `indented_code_block` nodes. */
  class IndentedCodeBlock extends @md_indented_code_block, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "IndentedCodeBlock" }

    /** Gets the `i`th child of this node. */
    final BlockContinuation getChild(int i) { md_indented_code_block_child(this, i, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() { md_indented_code_block_child(this, _, result) }
  }

  /** A class representing `info_string` nodes. */
  class InfoString extends @md_info_string, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "InfoString" }

    /** Gets the `i`th child of this node. */
    final AstNode getChild(int i) { md_info_string_child(this, i, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() { md_info_string_child(this, _, result) }
  }

  /** A class representing `inline` nodes. */
  class Inline extends @md_inline, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "Inline" }

    /** Gets the `i`th child of this node. */
    final BlockContinuation getChild(int i) { md_inline_child(this, i, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() { md_inline_child(this, _, result) }
  }

  /** A class representing `language` nodes. */
  class Language extends @md_language, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "Language" }

    /** Gets the `i`th child of this node. */
    final AstNode getChild(int i) { md_language_child(this, i, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() { md_language_child(this, _, result) }
  }

  /** A class representing `link_destination` nodes. */
  class LinkDestination extends @md_link_destination, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "LinkDestination" }

    /** Gets the `i`th child of this node. */
    final AstNode getChild(int i) { md_link_destination_child(this, i, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() { md_link_destination_child(this, _, result) }
  }

  /** A class representing `link_label` nodes. */
  class LinkLabel extends @md_link_label, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "LinkLabel" }

    /** Gets the `i`th child of this node. */
    final AstNode getChild(int i) { md_link_label_child(this, i, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() { md_link_label_child(this, _, result) }
  }

  /** A class representing `link_reference_definition` nodes. */
  class LinkReferenceDefinition extends @md_link_reference_definition, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "LinkReferenceDefinition" }

    /** Gets the `i`th child of this node. */
    final AstNode getChild(int i) { md_link_reference_definition_child(this, i, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() {
      md_link_reference_definition_child(this, _, result)
    }
  }

  /** A class representing `link_title` nodes. */
  class LinkTitle extends @md_link_title, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "LinkTitle" }

    /** Gets the `i`th child of this node. */
    final AstNode getChild(int i) { md_link_title_child(this, i, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() { md_link_title_child(this, _, result) }
  }

  /** A class representing `list` nodes. */
  class List extends @md_list, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "List" }

    /** Gets the `i`th child of this node. */
    final ListItem getChild(int i) { md_list_child(this, i, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() { md_list_child(this, _, result) }
  }

  /** A class representing `list_item` nodes. */
  class ListItem extends @md_list_item, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "ListItem" }

    /** Gets the `i`th child of this node. */
    final AstNode getChild(int i) { md_list_item_child(this, i, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() { md_list_item_child(this, _, result) }
  }

  /** A class representing `list_marker_dot` tokens. */
  class ListMarkerDot extends @md_token_list_marker_dot, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "ListMarkerDot" }
  }

  /** A class representing `list_marker_minus` tokens. */
  class ListMarkerMinus extends @md_token_list_marker_minus, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "ListMarkerMinus" }
  }

  /** A class representing `list_marker_parenthesis` tokens. */
  class ListMarkerParenthesis extends @md_token_list_marker_parenthesis, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "ListMarkerParenthesis" }
  }

  /** A class representing `list_marker_plus` tokens. */
  class ListMarkerPlus extends @md_token_list_marker_plus, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "ListMarkerPlus" }
  }

  /** A class representing `list_marker_star` tokens. */
  class ListMarkerStar extends @md_token_list_marker_star, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "ListMarkerStar" }
  }

  /** A class representing `minus_metadata` tokens. */
  class MinusMetadata extends @md_token_minus_metadata, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "MinusMetadata" }
  }

  /** A class representing `numeric_character_reference` tokens. */
  class NumericCharacterReference extends @md_token_numeric_character_reference, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "NumericCharacterReference" }
  }

  /** A class representing `paragraph` nodes. */
  class Paragraph extends @md_paragraph, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "Paragraph" }

    /** Gets the `i`th child of this node. */
    final AstNode getChild(int i) { md_paragraph_child(this, i, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() { md_paragraph_child(this, _, result) }
  }

  /** A class representing `pipe_table` nodes. */
  class PipeTable extends @md_pipe_table, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "PipeTable" }

    /** Gets the `i`th child of this node. */
    final AstNode getChild(int i) { md_pipe_table_child(this, i, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() { md_pipe_table_child(this, _, result) }
  }

  /** A class representing `pipe_table_align_left` tokens. */
  class PipeTableAlignLeft extends @md_token_pipe_table_align_left, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "PipeTableAlignLeft" }
  }

  /** A class representing `pipe_table_align_right` tokens. */
  class PipeTableAlignRight extends @md_token_pipe_table_align_right, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "PipeTableAlignRight" }
  }

  /** A class representing `pipe_table_cell` tokens. */
  class PipeTableCell extends @md_token_pipe_table_cell, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "PipeTableCell" }
  }

  /** A class representing `pipe_table_delimiter_cell` nodes. */
  class PipeTableDelimiterCell extends @md_pipe_table_delimiter_cell, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "PipeTableDelimiterCell" }

    /** Gets the `i`th child of this node. */
    final AstNode getChild(int i) { md_pipe_table_delimiter_cell_child(this, i, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() {
      md_pipe_table_delimiter_cell_child(this, _, result)
    }
  }

  /** A class representing `pipe_table_delimiter_row` nodes. */
  class PipeTableDelimiterRow extends @md_pipe_table_delimiter_row, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "PipeTableDelimiterRow" }

    /** Gets the `i`th child of this node. */
    final PipeTableDelimiterCell getChild(int i) {
      md_pipe_table_delimiter_row_child(this, i, result)
    }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() { md_pipe_table_delimiter_row_child(this, _, result) }
  }

  /** A class representing `pipe_table_header` nodes. */
  class PipeTableHeader extends @md_pipe_table_header, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "PipeTableHeader" }

    /** Gets the `i`th child of this node. */
    final PipeTableCell getChild(int i) { md_pipe_table_header_child(this, i, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() { md_pipe_table_header_child(this, _, result) }
  }

  /** A class representing `pipe_table_row` nodes. */
  class PipeTableRow extends @md_pipe_table_row, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "PipeTableRow" }

    /** Gets the `i`th child of this node. */
    final PipeTableCell getChild(int i) { md_pipe_table_row_child(this, i, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() { md_pipe_table_row_child(this, _, result) }
  }

  /** A class representing `plus_metadata` tokens. */
  class PlusMetadata extends @md_token_plus_metadata, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "PlusMetadata" }
  }

  /** A class representing `section` nodes. */
  class Section extends @md_section, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "Section" }

    /** Gets the `i`th child of this node. */
    final AstNode getChild(int i) { md_section_child(this, i, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() { md_section_child(this, _, result) }
  }

  /** A class representing `setext_h1_underline` tokens. */
  class SetextH1Underline extends @md_token_setext_h1_underline, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "SetextH1Underline" }
  }

  /** A class representing `setext_h2_underline` tokens. */
  class SetextH2Underline extends @md_token_setext_h2_underline, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "SetextH2Underline" }
  }

  /** A class representing `setext_heading` nodes. */
  class SetextHeading extends @md_setext_heading, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "SetextHeading" }

    /** Gets the node corresponding to the field `heading_content`. */
    final Paragraph getHeadingContent() { md_setext_heading_def(this, result) }

    /** Gets the `i`th child of this node. */
    final AstNode getChild(int i) { md_setext_heading_child(this, i, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() {
      md_setext_heading_def(this, result) or md_setext_heading_child(this, _, result)
    }
  }

  /** A class representing `task_list_marker_checked` tokens. */
  class TaskListMarkerChecked extends @md_token_task_list_marker_checked, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "TaskListMarkerChecked" }
  }

  /** A class representing `task_list_marker_unchecked` tokens. */
  class TaskListMarkerUnchecked extends @md_token_task_list_marker_unchecked, Token {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "TaskListMarkerUnchecked" }
  }

  /** A class representing `thematic_break` nodes. */
  class ThematicBreak extends @md_thematic_break, AstNode {
    /** Gets the name of the primary QL class for this element. */
    final override string getAPrimaryQlClass() { result = "ThematicBreak" }

    /** Gets the child of this node. */
    final BlockContinuation getChild() { md_thematic_break_child(this, result) }

    /** Gets a field or child node of this node. */
    final override AstNode getAFieldOrChild() { md_thematic_break_child(this, result) }
  }
}
