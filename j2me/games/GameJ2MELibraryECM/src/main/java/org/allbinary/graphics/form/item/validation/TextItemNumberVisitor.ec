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
import "LogUtil"
import "BooleanFactory"
import "StringValidationUtil"
import "TextNotificationUtil"
import "CommonStrings"

public class TextItemNumberVisitor : Visitor
{
public:
   LogUtil logUtil;

   void jfields_TextItemNumberVisitor()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TextItemNumberVisitor jinit_TextItemNumberVisitor_0()
   {
      jinit_Visitor_0();
      jfields_TextItemNumberVisitor();
      {
      }
      return this;
   }
   virtual JObject visit(JObject anyType)
   {
      BooleanFactory jtemp1;
      TextNotificationUtil jtemp2;
      BooleanFactory jtemp3;
      BooleanFactory jtemp4;
        JString value;
        value = ((JString)(anyType));
        if (value.length() < 2) {
            StringValidationUtil stringValidationUtil;
            stringValidationUtil = StringValidationUtil_getInstance();
            if (stringValidationUtil.isNumber(value)) {
                jtemp4 = BooleanFactory_getInstance();
                return jtemp4.TRUE;
            } else {
                {
                    JR_Frame jtry1;
                    Throwable jrethrow1 = null;
                    JR_push(&jtry1);
                    if (setjmp(jtry1.buf) == 0) {
                    jtemp2 = TextNotificationUtil_getInstance();
                    jtemp2.fireError(JR_lit("Numbers Only"));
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
                jtemp3 = BooleanFactory_getInstance();
                return jtemp3.FALSE;
            }
        } else {
            jtemp1 = BooleanFactory_getInstance();
            return jtemp1.FALSE;
        }
   }
};


void TextItemNumberVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


