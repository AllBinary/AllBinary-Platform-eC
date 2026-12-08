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
// package org.allbinary.logic.visual.dhtml.html.select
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
import "LineReader"
import "StringUtil"

public class HtmlSelect : HtmlTag
{
public:
   JString END;
   JString STARTSELECT;
   JString ENDSELECT;
   JString SIZE;
   JString NAME;
   JString STARTOPTION;
   JString SELETED;
   JString ENDOPTION;
   JString before;
   JString name;
   JString after;
   JString size;
   JString selected;
   BasicArrayList options;
   JString multiple;
   bool isMultipleSelect;

   void jfields_HtmlSelect()
   {
    this.END = JR_lit(">");
    this.STARTSELECT = JR_lit("<SELECT ");
    this.ENDSELECT = JR_lit("</SELECT>");
    this.SIZE = JR_lit("SIZE=\"");
    this.NAME = JR_lit("NAME=\"");
    this.STARTOPTION = JR_lit("<OPTION");
    this.SELETED = JR_lit("SELECTED");
    this.ENDOPTION = JR_lit("</OPTION>");
    this.multiple = JR_lit("multiple");
    this.isMultipleSelect = false;
   }
   HtmlSelect jinit_HtmlSelect_4(JString before, JString size, JString name, JString after)
   {
      jinit_HtmlTag_0();
      jfields_HtmlSelect();
      {
        this.before = before;
        this.size = size;
        this.name = name;
        this.after = after;
        this.options = (BasicArrayListD { }).jinit_BasicArrayListD_0();
      }
      return this;
   }
   virtual void addOption(JString key)
   {
        this.options.add(key);
   }
   virtual void addOptions(JString fileName)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            LineReader lineReader;
            lineReader = (LineReader { }).jinit_LineReader_1(fileName);
            while (lineReader.hasNext()) {
                JString option;
                option = lineReader.next();
                this.addOption(option);
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.addOption(JR_lit("Error"));
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void setSelected(JString selected)
   {
        this.selected = selected;
   }
   virtual bool isMultiple()
   {
        return this.isMultipleSelect;
   }
   virtual void setMultiple(bool value)
   {
        this.isMultipleSelect = value;
   }
   JString getOptions()
   {
        StringUtil stringUtil;
        JString result;
        JObject * optionsArray;
        int optionsSize;
        stringUtil = StringUtil_getInstance();
        result = stringUtil.EMPTY_STRING;
        optionsArray = this.options.toArray();
        optionsSize = JR_len(optionsArray);
        { int i; for (i = 0; i < optionsSize; i++) {
            JString value;
            value = ((JString)(optionsArray[i]));
            if (value != null && value.compareTo(stringUtil.EMPTY_STRING) != 0) {
                result = JR_concat(JR_ofString(result), JR_ofString(this.STARTOPTION));
                result = JR_concat(JR_ofString(result), JR_ofString(this.END));
                result = JR_concat(JR_ofString(result), JR_ofString(value));
                result = JR_concat(JR_ofString(result), JR_ofString(this.ENDOPTION));
            }
        } }
        return result;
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
        result = JR_concat(JR_ofString(result), JR_ofString(this.STARTSELECT));
        result = JR_concat(JR_ofString(result), JR_ofString(this.NAME));
        result = JR_concat(JR_ofString(result), JR_ofString(this.name));
        result = JR_concat(JR_ofString(result), JR_ofString(JR_lit("\" ")));
        result = JR_concat(JR_ofString(result), JR_ofString(this.SIZE));
        result = JR_concat(JR_ofString(result), JR_ofString(this.size));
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
        if (this.isMultiple()) {
            result = JR_concat(JR_ofString(result), JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit(" ")), JR_ofString(this.multiple))), JR_ofString(JR_lit(" ")))));
        }
        result = JR_concat(JR_ofString(result), JR_ofString(this.END));
        result = JR_concat(JR_ofString(result), JR_ofObject(this.getOptions()));
        result = JR_concat(JR_ofString(result), JR_ofString(this.ENDSELECT));
        result = JR_concat(JR_ofString(result), JR_ofString(this.after));
        return result;
   }
};


void HtmlSelect_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


