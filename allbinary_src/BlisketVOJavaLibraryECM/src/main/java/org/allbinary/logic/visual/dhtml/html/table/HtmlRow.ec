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
import "HtmlCell"
import "StringUtil"

public class HtmlRow : HtmlTag
{
public:
   JString END;
   JString START;
   JString ENDTAG;
   int numberOfColumns;
   JString before;
   JString after;
   BasicArrayList htmlCellsVector;

   void jfields_HtmlRow()
   {
    this.END = JR_lit(">");
    this.START = JR_lit("<tr ");
    this.ENDTAG = JR_lit("</tr>");
    this.numberOfColumns = 0;
   }
   HtmlRow jinit_HtmlRow_2(JString before, JString after)
   {
      jinit_HtmlTag_0();
      jfields_HtmlRow();
      {
        this.before = JString_copy(before);
        this.after = JString_copy(after);
        this.htmlCellsVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
      }
      return this;
   }
   virtual void addCell(HtmlCell htmlCell)
   {
        this.htmlCellsVector.add(htmlCell);
        this.numberOfColumns++;
   }
   virtual int getNumberOfColumns()
   {
        return this.numberOfColumns;
   }
   virtual JString toString()
   {
      JObject jtemp2;
        StringUtil stringUtil;
        JString result;
        JObject * attributeKeys;
        int attributeSize;
        int cellSize;
        stringUtil = StringUtil_getInstance();
        result = stringUtil.EMPTY_STRING;
        
        attributeKeys = ((JObject *)((void * (*)(void *))JR_method(this.otherAttributes.keySet(), "toArray"))(this.otherAttributes.keySet()));
        attributeSize = JR_len(attributeKeys);
        cellSize = this.htmlCellsVector.size();
        result = this.before;
        result = JR_concat(JR_ofString(result), JR_ofString(this.START));
        result = JR_concat(JR_ofString(result), JR_ofString(JR_lit(" ")));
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
        { int i; for (i = 0; i < cellSize; i++) {
            jtemp2 = this.htmlCellsVector.get_(i);
            result = JR_concat(JR_ofString(result), JR_ofString(jtemp2.toString()));
            result = JR_concat(JR_ofString(result), JR_ofString(JR_lit(" ")));
        } }
        result = JR_concat(JR_ofString(result), JR_ofString(this.ENDTAG));
        result = JR_concat(JR_ofString(result), JR_ofString(this.after));
        return result;
   }
};


void HtmlRow_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


