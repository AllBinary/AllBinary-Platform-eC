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
// package org.allbinary.game.configuration.feature
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ItemCommandListener"
import "LogUtil"
import "GameOptionsForm"
import "StringMaker"
import "CommonLabels"
import "MidletStrings"
import "GameConfigurationGauge"
import "GameConfigurationUtil"
import "CommonStrings"
import "Command"
import "LcduiItem"

public class GameFeatureItemCommandListener : JObject
{
public:
   LogUtil logUtil;
   GameOptionsForm gameOptionsForm;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ItemCommandListener") || JObject::jimplements(jname);
   }

   void jfields_GameFeatureItemCommandListener()
   {
    this.logUtil = LogUtil_getInstance();
   }
   GameFeatureItemCommandListener jinit_GameFeatureItemCommandListener_1(GameOptionsForm gameOptionsForm)
   {
      jinit_JObject_0();
      jfields_GameFeatureItemCommandListener();
      {
        this.gameOptionsForm = gameOptionsForm;
      }
      return this;
   }
   virtual void commandAction_2_CommandLcduiItem(Command command, LcduiItem item)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      CommonLabels jtemp4;
      MidletStrings jtemp5;
      GameConfigurationUtil jtemp6;
      MidletStrings jtemp7;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString itemLabel;
            itemLabel = item.getLabel_0();
            jtemp4 = CommonLabels_getInstance();
            jtemp3 = (StringMaker { }).jinit_StringMaker_0();
            jtemp2 = jtemp3.append(jtemp4.ITEM_LABEL);
            jtemp1 = jtemp2.append(itemLabel);
            jtemp5 = MidletStrings_getInstance();
            this.logUtil.putF(jtemp1.toString(), this, jtemp5.COMMAND_ACTION);
            if (JR_isA(item, class(GameConfigurationGauge))) {
                jtemp6 = GameConfigurationUtil_getInstance();
                jtemp6.change(this.gameOptionsForm, ((GameConfigurationGauge)(item)));
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            jtemp7 = MidletStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, jtemp7.COMMAND_ACTION, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void GameFeatureItemCommandListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


