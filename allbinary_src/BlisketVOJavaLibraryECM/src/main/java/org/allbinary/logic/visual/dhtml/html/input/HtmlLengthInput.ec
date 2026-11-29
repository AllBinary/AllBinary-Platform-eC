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
import "HtmlValueInput"

public class HtmlLengthInput : HtmlValueInput
{
public:
   JString MAXLENGTH;
   JString SIZE;
   JString length;
   JString size;

   void jfields_HtmlLengthInput()
   {
    this.MAXLENGTH = JR_lit("MAXLENGTH");
    this.SIZE = JR_lit("SIZE");
   }
   HtmlLengthInput jinit_HtmlLengthInput_5(JString before, JString type, JString name, JString value, JString after)
   {
      {
        jinit_HtmlValueInput_5(before, type, name, value, after);
        jfields_HtmlLengthInput();
      }
      return this;
   }
   virtual void setMaxLength(Integer length)
   {
        JR_len(this) = JString_copy(length.toString());
        this.addAttribute(this.MAXLENGTH, JR_len(this));
   }
   virtual void setSize(Integer size)
   {
        this.size = JString_copy(size.toString());
        this.addAttribute(this.MAXLENGTH, this.size);
   }
};


void HtmlLengthInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


