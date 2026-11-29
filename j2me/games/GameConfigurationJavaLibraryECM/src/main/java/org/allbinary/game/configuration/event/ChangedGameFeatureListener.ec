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
import "BaseChangedGameFeatureListener"
import "GameConfiguration"

public class ChangedGameFeatureListener : BaseChangedGameFeatureListener
{
public:

   ChangedGameFeatureListener jinit_ChangedGameFeatureListener_0()
   {
      jinit_BaseChangedGameFeatureListener_0();
      return this;
   }
   virtual bool isChangedGameConfiguration(GameConfiguration gameConfiguration)
   {
        return this.list.contains(gameConfiguration);
   }
};

ChangedGameFeatureListener ChangedGameFeatureListener_gameFeatureListener;

void ChangedGameFeatureListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ChangedGameFeatureListener_gameFeatureListener = (ChangedGameFeatureListener { }).jinit_ChangedGameFeatureListener_0();
}

ChangedGameFeatureListener ChangedGameFeatureListener_getInstance()
{
        return (ChangedGameFeatureListener_jclinit(), ChangedGameFeatureListener_gameFeatureListener);
}


