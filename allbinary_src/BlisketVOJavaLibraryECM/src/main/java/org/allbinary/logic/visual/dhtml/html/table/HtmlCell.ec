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
import "StringUtil"

public class HtmlCell : HtmlTag
{
public:
   JString END;
   JString START;
   JString ENDTAG;
   JString HEIGHT;
   JString WIDTH;
   JString height;
   JString width;
   JString before;
   JString body;
   JString after;

   void jfields_HtmlCell()
   {
    this.END = JR_lit(">");
    this.START = JR_lit("<td ");
    this.ENDTAG = JR_lit("</td>");
    this.HEIGHT = JR_lit("height");
    this.WIDTH = JR_lit("width");
   }
   HtmlCell jinit_HtmlCell_4(JString before, JString width, JString height, JString after)
   {
      jinit_HtmlTag_0();
      jfields_HtmlCell();
      {
        this.before = JString_copy(before);
        this.after = JString_copy(after);
        this.height = JString_copy(height);
        this.width = JString_copy(width);
        this.addAttribute(this.HEIGHT, this.height);
        this.addAttribute(this.WIDTH, this.width);
      }
      return this;
   }
   virtual void addText(JString body)
   {
        this.body = body;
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
        result = JR_concat(JR_ofString(result), JR_ofString(this.body));
        result = JR_concat(JR_ofString(result), JR_ofString(this.ENDTAG));
        result = JR_concat(JR_ofString(result), JR_ofString(this.after));
        return result;
   }
};


void HtmlCell_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


