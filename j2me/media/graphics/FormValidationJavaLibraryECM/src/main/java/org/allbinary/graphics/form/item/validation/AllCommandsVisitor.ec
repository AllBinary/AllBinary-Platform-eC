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

public class AllCommandsVisitor : Visitor
{
public:
   AllCommandsVisitor jinit_AllCommandsVisitor_0()
   {
      jinit_Visitor_0();
      {
      }
      return this;
   }
   virtual JObject visit(JObject anyType)
   {
      BooleanFactory jtemp1;
        jtemp1 = BooleanFactory_getInstance();
        return jtemp1.TRUE;
   }
};


void AllCommandsVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


