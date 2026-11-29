// Generated Code Do Not Modify
// package org.allbinary.logic.communication.sql
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonSeps"

public class SqlStrings : JObject
{
public:
   JString CREATE_DATABASE;
   JString DROP_TABLE;
   JString CREATE_TABLE;
   JString START;
   JString SELECT;
   JString FROM;
   JString SELECT_ALL;
   JString WHERE;
   JString AND;
   JString UPDATE;
   JString SET;
   JString SELECT_ALL_FROM;
   JString DELETE;
   JString LIKE_QUOTE;
   JString INSERT_INTO;
   JString VALUES;
   JString ORDER_BY;
   JString COUNT;
   JString ASC;
   JString DESC;
   JString PRIMARY_KEY;
   JString END;
   JString EQUAL_QUOTE;
   JString CLOSE_QUOTE;
   JString EQUAL_QUOTE_NO_SPACE;
   JString ESCAPE;
   JString DOUBLE_ESCAPE;
   JString MORE_THAN_QUOTE;
   JString LESS_THAN_QUOTE;
   JString SINGLE_QUOTE_COMMA_SEP;
   JString ID;
   JString SQL_STATEMENT_LABEL;
   JString COLUMN_VALUE;
   JString CREATE_RETURN;
   JString FIELD_VALUE;

   void jfields_SqlStrings()
   {
      CommonSeps jtemp1;
    this.CREATE_DATABASE = JR_lit("CREATE DATABASE ");
    this.DROP_TABLE = JR_lit("DROP TABLE ");
    this.CREATE_TABLE = JR_lit("CREATE TABLE ");
    this.START = JR_lit(" (");
    this.SELECT = JR_lit("SELECT ");
    this.FROM = JR_lit(" FROM ");
    this.SELECT_ALL = JR_lit("SELECT *");
    this.WHERE = JR_lit(" WHERE ");
    this.AND = JR_lit(" AND ");
    this.UPDATE = JR_lit("UPDATE ");
    this.SET = JR_lit(" SET ");
    this.SELECT_ALL_FROM = JR_concat(JR_ofString(this.SELECT_ALL), JR_ofString(this.FROM));
    this.DELETE = JR_lit("DELETE");
    this.LIKE_QUOTE = JR_lit(" LIKE \"");
    this.INSERT_INTO = JR_lit("INSERT INTO ");
    this.VALUES = JR_lit(" VALUES ('");
    this.ORDER_BY = JR_lit("ORDER BY");
    this.COUNT = JR_lit("COUNT(");
    this.ASC = JR_lit("ASC");
    this.DESC = JR_lit("DESC");
    this.PRIMARY_KEY = JR_lit("PRIMARY KEY(");
    this.END = JR_lit(") )");
    this.EQUAL_QUOTE = JR_lit(" = \"");
    jtemp1 = CommonSeps_getInstance();
    this.CLOSE_QUOTE = jtemp1.QUOTE;
    this.EQUAL_QUOTE_NO_SPACE = JR_lit("=\"");
    this.ESCAPE = JR_lit("\\");
    this.DOUBLE_ESCAPE = JR_lit("\\\\");
    this.MORE_THAN_QUOTE = JR_lit(" > \"");
    this.LESS_THAN_QUOTE = JR_lit(" < \"");
    this.SINGLE_QUOTE_COMMA_SEP = JR_lit("','");
    this.ID = JR_lit("ID");
    this.SQL_STATEMENT_LABEL = JR_lit("SQL Statement: ");
    this.COLUMN_VALUE = JR_lit("\nColumn Value: ");
    this.CREATE_RETURN = JR_lit(" Created Successfully");
    this.FIELD_VALUE = JR_lit("\nField Value: ");
   }

   SqlStrings jinit_SqlStrings_0()
   {
      jinit_JObject_0();
      jfields_SqlStrings();
      return this;
   }
};

SqlStrings SqlStrings_instance;

void SqlStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SqlStrings_instance = (SqlStrings { }).jinit_SqlStrings_0();
}

SqlStrings SqlStrings_getInstance()
{
        return (SqlStrings_jclinit(), SqlStrings_instance);
}


