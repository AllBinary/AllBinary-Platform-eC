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
// package org.allbinary.logic.visual.dhtml.html.table
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HtmlTag"
import "BasicArrayList"
import "BasicArrayListD"
import "CommonPhoneStrings"
import "HtmlRow"
import "StringUtil"

public class HtmlTable : HtmlTag
{
public:
   JString END;
   JString START;
   JString ENDTAG;
   JString CLASS;
   JString DIRECTION;
   JString ID;
   JString LANG;
   JString UNITS;
   JString BORDER;
   JString CELLPADDING;
   JString CELLSPACING;
   JString COLS;
   JString FLOAT;
   JString FRAME;
   JString RULES;
   JString STYLE;
   JString BORDERCOLLAPSE;
   int numberOfColumns;
   JString before;
   JString border;
   JString cellpadding;
   JString cellspacing;
   JString style;
   JString name;
   JString after;
   BasicArrayList htmlRowsVector;

   void jfields_HtmlTable()
   {
    this.END = JR_lit(">");
    this.START = JR_lit("<table ");
    this.ENDTAG = JR_lit("</table>");
    this.CLASS = JR_lit("class");
    this.DIRECTION = JR_lit("dir");
    this.ID = JR_lit("id");
    this.LANG = JR_lit("lang");
    this.UNITS = JR_lit("units");
    this.BORDER = JR_lit("border");
    this.CELLPADDING = JR_lit("cellpadding");
    this.CELLSPACING = JR_lit("cellspacing");
    this.COLS = JR_lit("cols");
    this.FLOAT = JR_lit("float");
    this.FRAME = JR_lit("frame");
    this.RULES = JR_lit("rules");
    this.STYLE = JR_lit("style");
    this.BORDERCOLLAPSE = JR_lit("border-collapse: collapse");
    this.numberOfColumns = 0;
   }
   HtmlTable jinit_HtmlTable_4(JString before, JString cellpadding, JString cellspacing, JString after)
   {
      CommonPhoneStrings jtemp1;
      jinit_HtmlTag_0();
      jfields_HtmlTable();
      {
        this.before = before;
        this.cellpadding = cellpadding;
        this.cellspacing = cellspacing;
        this.after = after;
        this.htmlRowsVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp1 = CommonPhoneStrings_getInstance();
        this.addAttribute(this.BORDER, jtemp1.ZERO);
        this.addAttribute(this.CELLPADDING, this.cellpadding);
        this.addAttribute(this.CELLSPACING, this.cellspacing);
        this.addAttribute(this.STYLE, this.BORDERCOLLAPSE);
      }
      return this;
   }
   virtual void addRow(HtmlRow htmlRow)
   {
        if (this.numberOfColumns < htmlRow.getNumberOfColumns()) {
            this.numberOfColumns = htmlRow.getNumberOfColumns();
        }
        this.htmlRowsVector.add(htmlRow);
   }
   virtual JString toString()
   {
      JObject jtemp3;
        StringUtil stringUtil;
        JString result;
        JObject * attributeKeys;
        int size;
        stringUtil = StringUtil_getInstance();
        result = stringUtil.EMPTY_STRING;
        
        attributeKeys = ((JObject *)((void * (*)(void *))JR_method(this.otherAttributes.keySet(), "toArray"))(this.otherAttributes.keySet()));
        result = this.before;
        result = JR_concat(JR_ofString(result), JR_ofString(this.START));
        result = JR_concat(JR_ofString(result), JR_ofString(JR_lit(" ")));
        { int i; for (i = 0; i < JR_len(attributeKeys); i++) {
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
        size = this.htmlRowsVector.size();
        { int i; for (i = 0; i < size; i++) {
            jtemp3 = this.htmlRowsVector.get_(i);
            result = JR_concat(JR_ofString(result), JR_ofString(jtemp3.toString()));
            result = JR_concat(JR_ofString(result), JR_ofString(JR_lit(" ")));
        } }
        result = JR_concat(JR_ofString(result), JR_ofString(this.ENDTAG));
        result = JR_concat(JR_ofString(result), JR_ofString(this.after));
        return result;
   }
};


void HtmlTable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


