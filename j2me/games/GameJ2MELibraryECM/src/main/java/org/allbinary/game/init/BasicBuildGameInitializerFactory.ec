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
import "GameInitializationInterfaceFactoryInterface"
import "BaseGameInitialization"
import "GameInitializationInterface"

public class BasicBuildGameInitializerFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GameInitializationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   BasicBuildGameInitializerFactory jinit_BasicBuildGameInitializerFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JObject getInstance()
   {
        return (BaseGameInitialization_jclinit(), BaseGameInitialization_NULL_BASE_GAME_INITIALIZATION);
   }
};

BasicBuildGameInitializerFactory BasicBuildGameInitializerFactory_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY;

void BasicBuildGameInitializerFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicBuildGameInitializerFactory_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY = (BasicBuildGameInitializerFactory { }).jinit_BasicBuildGameInitializerFactory_0();
}


