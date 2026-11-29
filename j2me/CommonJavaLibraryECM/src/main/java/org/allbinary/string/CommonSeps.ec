/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2011 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.string
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringMaker"

public class CommonSeps : JObject
{
public:
   JString NEW_LINE;
   JString SEMICOLON;
   JString EQUALS;
   JString SPACE;
   JString COMMA;
   JString COLON;
   JString PERIOD;
   JString UNDERSCORE;
   JString COLON_SEP;
   JString COMMA_SEP;
   JString PARENTHESIS_OPEN;
   JString PARENTHESIS_CLOSE;
   JString BRACE_OPEN;
   JString BRACE_CLOSE;
   JString BRACKET_OPEN;
   JString BRACKET_CLOSE;
   JString DASH;
   JString PERCENT;
   JString AMPERSAND;
   JString FORWARD_SLASH;
   JString BACK_SLASH;
   JString QUESTION;
   JString QUOTE;
   JString QUOTE_END;
   JString COMMENT;
   JString INDENT;

   void jfields_CommonSeps()
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
    this.NEW_LINE = JR_lit("\n");
    this.SEMICOLON = JR_lit(";");
    this.EQUALS = JR_lit("=");
    this.SPACE = JR_lit(" ");
    this.COMMA = JR_lit(",");
    this.COLON = JR_lit(":");
    this.PERIOD = JR_lit(".");
    this.UNDERSCORE = JR_lit("_");
    jtemp3 = (StringMaker { }).jinit_StringMaker_0();
    jtemp2 = jtemp3.append(this.COLON);
    jtemp1 = jtemp2.append(this.SPACE);
    this.COLON_SEP = jtemp1.toString();
    jtemp6 = (StringMaker { }).jinit_StringMaker_0();
    jtemp5 = jtemp6.append(this.COMMA);
    jtemp4 = jtemp5.append(this.SPACE);
    this.COMMA_SEP = jtemp4.toString();
    this.PARENTHESIS_OPEN = JR_lit("(");
    this.PARENTHESIS_CLOSE = JR_lit(")");
    this.BRACE_OPEN = JR_lit("{");
    this.BRACE_CLOSE = JR_lit("}");
    this.BRACKET_OPEN = JR_lit("[");
    this.BRACKET_CLOSE = JR_lit("]");
    this.DASH = JR_lit("-");
    this.PERCENT = JR_lit("%");
    this.AMPERSAND = JR_lit("&");
    this.FORWARD_SLASH = JR_lit("/");
    this.BACK_SLASH = JR_lit("\\");
    this.QUESTION = JR_lit("?");
    this.QUOTE = JR_lit("\"");
    this.QUOTE_END = JR_lit("\",");
    this.COMMENT = JR_lit("//");
    this.INDENT = JR_lit("    ");
   }

   CommonSeps jinit_CommonSeps_0()
   {
      jinit_JObject_0();
      jfields_CommonSeps();
      return this;
   }
};

CommonSeps CommonSeps_instance;

void CommonSeps_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CommonSeps_instance = (CommonSeps { }).jinit_CommonSeps_0();
}

CommonSeps CommonSeps_getInstance()
{
        return (CommonSeps_jclinit(), CommonSeps_instance);
}


