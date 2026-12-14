parser grammar ERGraphQLParser;

options {
    tokenVocab = ERGraphQLLexer;
}

program
    :  program_stmt_list EOF
    ;

program_stmt_list
    : program_stmt*
    ;

program_stmt
    : query_stmt
    | rule_def_stmt
    ;

query_stmt
    : L_SQR_BKT FIND query_var_list WHERE where_clause_list R_SQR_BKT
    ;

query_var_list
    : VARIABLE*
    ;

rule_def_stmt
    : L_SQR_BKT rule_name = IDENTIFIER rule_var_list WHERE where_clause_list R_SQR_BKT
    ;

rule_var_list
    : VARIABLE*
    ;

where_clause_list
    : where_clause+
    ;

where_clause
    : entity_clause
    | rel_clause
    | predicate
    ;

entity_clause
    : L_SQR_BKT term attr term R_SQR_BKT
    ;

rel_clause
    : L_SQR_BKT L_PAREN term term R_PAREN attr term R_SQR_BKT
    ;

predicate
    : L_SQR_BKT L_PAREN op term_list R_PAREN R_SQR_BKT

attr
    : ATTR_IDENTIFIER
    ;

term_list
    : term*
    ;

term
    : VARIABLE
    | '_'
    | literal
    ;

literal
    : INT_LITERAL                       # int
    | FLOAT_LITERAL                     # float
    | STRING_LITERAL                    # string
    ;

