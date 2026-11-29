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
import "GameOptionsForm"
import "CommonStrings"
import "CommandForm"
import "CommandListener"
import "BasicColor"

public class GameOptionsFormFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_GameOptionsFormFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   GameOptionsFormFactory jinit_GameOptionsFormFactory_0()
   {
      jinit_JObject_0();
      jfields_GameOptionsFormFactory();
      {
      }
      return this;
   }
   virtual CommandForm init(JObject commandListener, JString title, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            { CommandForm jreturnValue = (GameOptionsForm { }).jinit_GameOptionsForm_4(commandListener, title, backgrounBasicColor, foregroundBasicColor); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.INIT, e);
            return CommandForm_getNullCommandForm();
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

GameOptionsFormFactory GameOptionsFormFactory_instance;

void GameOptionsFormFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameOptionsFormFactory_instance = (GameOptionsFormFactory { }).jinit_GameOptionsFormFactory_0();
}

GameOptionsFormFactory GameOptionsFormFactory_getInstance()
{
        return (GameOptionsFormFactory_jclinit(), GameOptionsFormFactory_instance);
}


