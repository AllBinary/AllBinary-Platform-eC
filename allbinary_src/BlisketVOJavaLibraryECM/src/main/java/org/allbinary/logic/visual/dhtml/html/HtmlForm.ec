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
// package org.allbinary.logic.visual.dhtml.html
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayList"
import "BasicArrayListD"
import "HtmlInput"
import "HtmlTable"
import "StringUtil"

public class HtmlForm : JObject
{
public:
   JString FORMBEGIN;
   JString END;
   JString FORMEND;
   JString ACTION;
   JString GET;
   JString POST;
   JString * METHODS;
   JString METHOD;
   JString method;
   JString action;
   BasicArrayList inputs;

   void jfields_HtmlForm()
   {
    this.FORMBEGIN = JR_lit("<form ");
    this.END = JR_lit(">");
    this.FORMEND = JR_lit("</form>");
    this.ACTION = JR_lit("ACTION=\"");
    this.GET = JR_lit("GET\"");
    this.POST = JR_lit("POST\"");
    this.METHODS = ((JString *) JR_arrayOfRef(2, this.GET, this.POST));
    this.METHOD = JR_lit("METHOD=\"");
   }
   HtmlForm jinit_HtmlForm_1(JString action)
   {
      jinit_JObject_0();
      jfields_HtmlForm();
      {
        this.action = action;
        this.inputs = (BasicArrayListD { }).jinit_BasicArrayListD_0();
      }
      return this;
   }
   virtual void setPost()
   {
        this.method = this.POST;
   }
   virtual void setGet()
   {
        this.method = this.GET;
   }
   virtual void addInput(HtmlInput htmlInput)
   {
        this.inputs.add(htmlInput);
   }
   virtual void addTable(HtmlTable htmlTable)
   {
        this.inputs.add(htmlTable);
   }
   virtual JString toString()
   {
      JObject jtemp1;
        StringUtil stringUtil;
        JString result;
        JObject * inputArray;
        int inputSize;
        stringUtil = StringUtil_getInstance();
        result = stringUtil.EMPTY_STRING;
        inputArray = this.inputs.toArray();
        inputSize = JR_len(inputArray);
        result = this.FORMBEGIN;
        result = JR_concat(JR_ofString(result), JR_ofString(this.METHOD));
        result = JR_concat(JR_ofString(result), JR_ofString(this.method));
        result = JR_concat(JR_ofString(result), JR_ofString(JR_lit("\" ")));
        result = JR_concat(JR_ofString(result), JR_ofString(this.ACTION));
        result = JR_concat(JR_ofString(result), JR_ofString(this.action));
        result = JR_concat(JR_ofString(result), JR_ofString(JR_lit("\" ")));
        result = JR_concat(JR_ofString(result), JR_ofString(this.END));
        { int i; for (i = 0; i < inputSize; i++) {
            jtemp1 = inputArray[i];
            result = JR_concat(JR_ofString(result), JR_ofString(jtemp1.toString()));
            result = JR_concat(JR_ofString(result), JR_ofString(JR_lit(" ")));
        } }
        result = JR_concat(JR_ofString(result), JR_ofString(this.FORMEND));
        return result;
   }
};


void HtmlForm_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


