/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "OperatingSystemFactory"
import "GenericOperatingSystem"
import "GameCommandsFactory"
import "MultiPlayerGameFeatureFactory"
import "MyCanvas"

public class PostGameCommandFactory : JObject
{
public:

   PostGameCommandFactory jinit_PostGameCommandFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void addCommands(MyCanvas canvas)
   {
      OperatingSystemFactory jtemp1;
      MultiPlayerGameFeatureFactory jtemp2;
        GenericOperatingSystem operatingSystemInterface;
        GameCommandsFactory gameCommandsFactory;
        jtemp1 = OperatingSystemFactory_getInstance();
        operatingSystemInterface = jtemp1.getOperatingSystemInstance();
        gameCommandsFactory = GameCommandsFactory_getInstance();
        if (!operatingSystemInterface.isOverScan()) {
            canvas.addCommand(gameCommandsFactory.TOGGLE_KEYBOARD);
        }
        jtemp2 = MultiPlayerGameFeatureFactory_getInstance();
        jtemp2.addCommands_1_Canvas(canvas);
   }
};

PostGameCommandFactory PostGameCommandFactory_instance;

void PostGameCommandFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PostGameCommandFactory_instance = (PostGameCommandFactory { }).jinit_PostGameCommandFactory_0();
}

PostGameCommandFactory PostGameCommandFactory_getInstance()
{
        return (PostGameCommandFactory_jclinit(), PostGameCommandFactory_instance);
}


