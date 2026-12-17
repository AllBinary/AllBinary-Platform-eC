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
// package org.allbinary.game.init
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BaseGameInitialization"
import "CommonStrings"
import "ResourceInitialization"
import "ResourceLoadingLevelFactory"
import "ProgressCanvasFactory"
import "ProgressCanvas"
import "SmallIntegerSingletonFactory"
import "PointFactory"
import "AngleFactory"
import "AbeClientInformationInterface"
import "CommandListener"

public class CommonGameInitialization : BaseGameInitialization
{
public:
   CommonStrings commonStrings;

   void jfields_CommonGameInitialization()
   {
    this.commonStrings = CommonStrings_getInstance();
   }
   CommonGameInitialization jinit_CommonGameInitialization_2(ResourceInitialization * resourceInitializationArray, int portion)
   {
      {
        jinit_BaseGameInitialization_2((void *)(resourceInitializationArray), portion);
        jfields_CommonGameInitialization();
      }
      return this;
   }
   virtual void init(JObject abeClientInformation, JObject commandListener, int level)
   {
      SmallIntegerSingletonFactory jtemp1;
      PointFactory jtemp2;
      ResourceInitialization jtemp3;
        ResourceLoadingLevelFactory resourceLoadingLevelFactory;
        BaseGameInitialization::init(abeClientInformation, commandListener, level);
        resourceLoadingLevelFactory = ResourceLoadingLevelFactory_getInstance();
        if (!this.isGameInitialized() && level == resourceLoadingLevelFactory.LOAD_ALL.getLevel()) {
            ProgressCanvas progressCanvas;
            this.setGameInitialized(true);
            progressCanvas = ProgressCanvasFactory_getInstance();
            jtemp1 = SmallIntegerSingletonFactory_getInstance();
            jtemp1.init();
            progressCanvas.addNormalPortion(50, JR_lit("Integers"));
            jtemp2 = PointFactory_getInstance();
            jtemp2.init();
            progressCanvas.addNormalPortion(50, JR_lit("Points"));
            AngleFactory_getInstance();
            progressCanvas.addNormalPortion(50, JR_lit("Angles"));
            this.initGame();
            jtemp3 = this.resourceInitializationArray[JR_index((void *)(this.resourceInitializationArray), this.GAME_RESOURCES)];
            jtemp3.init();
        }
        BaseGameInitialization::resourceInitialization(level);
   }
   virtual void initGame()
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
};


void CommonGameInitialization_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


