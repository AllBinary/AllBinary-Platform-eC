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
// package org.allbinary.game.configuration.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryEventObject"
import "ResourceLoadingLevelFactory"
import "ResourceLoadingLevel"

public class GameInitializedEvent : AllBinaryEventObject
{
public:
   ResourceLoadingLevel resourceLoadingLevel;
   int level;

   void jfields_GameInitializedEvent()
   {
      ResourceLoadingLevelFactory jtemp1;
    jtemp1 = ResourceLoadingLevelFactory_getInstance();
    this.resourceLoadingLevel = jtemp1.LEVEL;
   }
   GameInitializedEvent jinit_GameInitializedEvent_1(JObject anyType)
   {
      {
        jinit_AllBinaryEventObject_1(anyType);
        jfields_GameInitializedEvent();
      }
      return this;
   }
   virtual void setLevel(int level)
   {
      ResourceLoadingLevelFactory jtemp2;
        this.level = level;
        jtemp2 = ResourceLoadingLevelFactory_getInstance();
        this.resourceLoadingLevel = jtemp2.LEVEL;
   }
   virtual int getLevel()
   {
        return this.level;
   }
   virtual void setResourceLoadingLevel(ResourceLoadingLevel resourceLoadingLevel)
   {
        this.resourceLoadingLevel = resourceLoadingLevel;
        this.level = this.resourceLoadingLevel.getLevel();
   }
   virtual ResourceLoadingLevel getResourceLoadingLevel()
   {
        return this.resourceLoadingLevel;
   }
};


void GameInitializedEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


