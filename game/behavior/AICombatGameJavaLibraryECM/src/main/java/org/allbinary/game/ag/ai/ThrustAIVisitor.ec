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
// package org.allbinary.game.ag.ai
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Visitor"
import "LogUtil"
import "BooleanFactory"
import "BasicAI"
import "Canvas"
import "CommonStrings"

public class ThrustAIVisitor : Visitor
{
public:
   LogUtil logUtil;
   Boolean TRUE;

   void jfields_ThrustAIVisitor()
   {
      BooleanFactory jtemp1;
    this.logUtil = LogUtil_getInstance();
    jtemp1 = BooleanFactory_getInstance();
    this.TRUE = jtemp1.TRUE;
   }
   ThrustAIVisitor jinit_ThrustAIVisitor_0()
   {
      jinit_Visitor_0();
      jfields_ThrustAIVisitor();
      {
      }
      return this;
   }
   virtual JObject visit(JObject anyType)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            BasicAI basicAI;
            basicAI = ((BasicAI)(anyType));
            basicAI.processKeyAI((Canvas_jclinit(), Canvas_UP));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.VISIT, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
        return this.TRUE;
   }
};


void ThrustAIVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


