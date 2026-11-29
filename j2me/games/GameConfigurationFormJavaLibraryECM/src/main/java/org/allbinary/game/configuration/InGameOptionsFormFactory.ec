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
// package org.allbinary.game.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "NullUtil"
import "CommandForm"
import "InGameOptionsForm"
import "CommonStrings"
import "CommandListener"
import "Init"
import "BasicColor"

public class InGameOptionsFormFactory : JObject
{
public:
   LogUtil logUtil;
   CommandForm SINGLETON;

   void jfields_InGameOptionsFormFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.SINGLETON = CommandForm_getNullCommandForm();
   }

   InGameOptionsFormFactory jinit_InGameOptionsFormFactory_0()
   {
      jinit_JObject_0();
      jfields_InGameOptionsFormFactory();
      return this;
   }
   virtual void init(JObject commandListener, Init initInterface, JString title, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (this.SINGLETON == CommandForm_getNullCommandForm()) {
                initInterface.init();
                this.SINGLETON = (InGameOptionsForm { }).jinit_InGameOptionsForm_4(commandListener, title, backgrounBasicColor, foregroundBasicColor);
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.INIT, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual CommandForm get_()
   {
        return this.SINGLETON;
   }
};

JObject InGameOptionsFormFactory_instance;

void InGameOptionsFormFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   InGameOptionsFormFactory_instance = jtemp1.NULL_OBJECT;
}

InGameOptionsFormFactory InGameOptionsFormFactory_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((InGameOptionsFormFactory_jclinit(), InGameOptionsFormFactory_instance) == jtemp2.NULL_OBJECT) {
            InGameOptionsFormFactory_instance = (InGameOptionsFormFactory { }).jinit_InGameOptionsFormFactory_0();
        }
        return ((InGameOptionsFormFactory)((InGameOptionsFormFactory_jclinit(), InGameOptionsFormFactory_instance)));
}


