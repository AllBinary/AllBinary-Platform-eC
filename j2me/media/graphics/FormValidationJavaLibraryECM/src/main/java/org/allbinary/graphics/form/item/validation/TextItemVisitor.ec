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
// package org.allbinary.graphics.form.item.validation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Visitor"
import "BooleanFactory"

public class TextItemVisitor : Visitor
{
public:
   TextItemVisitor jinit_TextItemVisitor_0()
   {
      jinit_Visitor_0();
      {
      }
      return this;
   }
   virtual JObject visit(JObject anyType)
   {
      BooleanFactory jtemp1;
      BooleanFactory jtemp2;
        JString value;
        value = ((JString)(anyType));
        if (value.length() < 2) {
            jtemp2 = BooleanFactory_getInstance();
            return jtemp2.TRUE;
        } else {
            jtemp1 = BooleanFactory_getInstance();
            return jtemp1.FALSE;
        }
   }
};


void TextItemVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


