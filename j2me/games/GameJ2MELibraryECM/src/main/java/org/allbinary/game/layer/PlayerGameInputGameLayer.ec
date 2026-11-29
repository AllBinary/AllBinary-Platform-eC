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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryGameLayer"
import "PlayerGameInputCompositeInterface"
import "PlayerGameInput"
import "StringUtil"
import "Rectangle"
import "PointFactory"
import "StaticViewPosition"
import "BasicArrayListD"
import "CanvasStrings"
import "AllBinaryLayerManager"
import "Graphics"

public class PlayerGameInputGameLayer : AllBinaryGameLayer
{
public:
   PlayerGameInput playerGameInput;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PlayerGameInputCompositeInterface") || !strcmp(jname, "GameInputInterface") || !strcmp(jname, "NamedInterface") || AllBinaryGameLayer::jimplements(jname);
   }
   PlayerGameInputGameLayer jinit_PlayerGameInputGameLayer_1(int playerInputId)
   {
      StringUtil jtemp1;
      PointFactory jtemp2;
      {
        CanvasStrings canvasStrings;
        jtemp2 = PointFactory_getInstance();
        jtemp1 = StringUtil_getInstance();
        jinit_AllBinaryGameLayer_3(jtemp1.EMPTY_STRING, (Rectangle { }).jinit_Rectangle_3(jtemp2.ZERO_ZERO, 0, 0), (StaticViewPosition { }).jinit_StaticViewPosition_3(0, 0, 0));
        this.playerGameInput = (PlayerGameInput { }).jinit_PlayerGameInput_3(this.getGameKeyEventList(), (BasicArrayListD { }).jinit_BasicArrayListD_0(), playerInputId);
        canvasStrings = CanvasStrings_getInstance();
        this.logUtil.putF(JR_lit("Danger Danger Danger: Should Not Be Called Except For Testing Input"), this, canvasStrings.PAINT);
      }
      return this;
   }
   virtual PlayerGameInput getPlayerGameInput()
   {
        return this.playerGameInput;
   }
   virtual void initInputProcessors()
   {
   }
   virtual void processInput(AllBinaryLayerManager myManager)
   {
   }
   virtual void paint(Graphics graphics)
   {
   }
};


void PlayerGameInputGameLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


