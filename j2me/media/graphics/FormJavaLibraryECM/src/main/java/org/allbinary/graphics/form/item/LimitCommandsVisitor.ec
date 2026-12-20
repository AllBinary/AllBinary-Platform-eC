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
// package org.allbinary.graphics.form.item
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Visitor"
import "DisplayInfoSingleton"
import "ScreenInfo"
import "Command"
import "BooleanFactory"
import "GameCommandsFactory"

public class LimitCommandsVisitor : Visitor
{
public:
   bool isNotSmallDisplay;
   LimitCommandsVisitor jinit_LimitCommandsVisitor_0()
   {
      ScreenInfo jtemp1;
      ScreenInfo jtemp2;
      jinit_Visitor_0();
      {
        DisplayInfoSingleton displayInfo;
        displayInfo = DisplayInfoSingleton_getInstance();
        jtemp1 = ScreenInfo_getInstance();
        jtemp2 = ScreenInfo_getInstance();
        this.isNotSmallDisplay = (displayInfo.isPortrait() && displayInfo.getLastHeight() > jtemp1.SMALL_WIDTH) || (!displayInfo.isPortrait() && displayInfo.getLastHeight() > jtemp2.SMALL_HEIGHT);
      }
      return this;
   }
   virtual JObject visit(JObject anyType)
   {
      GameCommandsFactory jtemp3;
      GameCommandsFactory jtemp4;
        Command command;
        BooleanFactory booleanFactory;
        command = ((Command)(anyType));
        booleanFactory = BooleanFactory_getInstance();
        jtemp3 = GameCommandsFactory_getInstance();
        jtemp4 = GameCommandsFactory_getInstance();
        if (this.isNotSmallDisplay || command.getPriority_0() == 1 || command == jtemp3.EXIT_COMMAND || command == jtemp4.EXIT_WITHOUT_PROGRESS_COMMAND) {
            return booleanFactory.TRUE;
        } else {
            return booleanFactory.FALSE;
        }
   }
};


void LimitCommandsVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


