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
// package org.allbinary.logic.visual.dhtml.html.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HtmlTag"
import "StringUtil"

public class HtmlInput : HtmlTag
{
public:
   JString END;
   JString STARTINPUT;
   JString ENDINPUT;
   JString TYPE;
   JString NAME;
   JString before;
   JString type;
   JString name;
   JString after;

   void jfields_HtmlInput()
   {
    this.END = JR_lit(">");
    this.STARTINPUT = JR_lit("<INPUT ");
    this.ENDINPUT = JR_lit("</INPUT>");
    this.TYPE = JR_lit("TYPE=\"");
    this.NAME = JR_lit("NAME=\"");
   }
   HtmlInput jinit_HtmlInput_4(JString before, JString type, JString name, JString after)
   {
      jinit_HtmlTag_0();
      jfields_HtmlInput();
      {
        this.before = before;
        this.type = type;
        this.name = name;
        this.after = after;
      }
      return this;
   }
   virtual JString toString()
   {
        StringUtil stringUtil;
        JString result;
        JObject * attributeKeys;
        int attributeSize;
        stringUtil = StringUtil_getInstance();
        result = stringUtil.EMPTY_STRING;
        
        attributeKeys = ((JObject *)((void * (*)(void *))JR_method(this.otherAttributes.keySet(), "toArray"))(this.otherAttributes.keySet()));
        attributeSize = JR_len(attributeKeys);
        result = this.before;
        result = JR_concat(JR_ofString(result), JR_ofString(this.STARTINPUT));
        result = JR_concat(JR_ofString(result), JR_ofString(this.TYPE));
        result = JR_concat(JR_ofString(result), JR_ofString(this.type));
        result = JR_concat(JR_ofString(result), JR_ofString(JR_lit("\" ")));
        result = JR_concat(JR_ofString(result), JR_ofString(this.NAME));
        result = JR_concat(JR_ofString(result), JR_ofString(this.name));
        result = JR_concat(JR_ofString(result), JR_ofString(JR_lit("\" ")));
        { int i; for (i = 0; i < attributeSize; i++) {
            JString key;
            JString value;
            key = ((JString)(attributeKeys[i]));
            value = ((JString)(this.otherAttributes.get_(key)));
            if (value != null && value.compareTo(stringUtil.EMPTY_STRING) != 0) {
                result = JR_concat(JR_ofString(result), JR_ofString(key));
                result = JR_concat(JR_ofString(result), JR_ofString(JR_lit("=\"")));
                result = JR_concat(JR_ofString(result), JR_ofString(value));
                result = JR_concat(JR_ofString(result), JR_ofString(JR_lit("\" ")));
            }
        } }
        result = JR_concat(JR_ofString(result), JR_ofString(this.END));
        result = JR_concat(JR_ofString(result), JR_ofString(this.ENDINPUT));
        result = JR_concat(JR_ofString(result), JR_ofString(this.after));
        return result;
   }
};


void HtmlInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


