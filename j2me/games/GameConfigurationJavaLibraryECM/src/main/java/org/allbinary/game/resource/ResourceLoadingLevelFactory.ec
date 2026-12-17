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
// package org.allbinary.game.resource
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ResourceLoadingLevel"

public class ResourceLoadingLevelFactory : JObject
{
public:
   ResourceLoadingLevel LOAD_EARLY;
   ResourceLoadingLevel LOAD_TOUCH;
   ResourceLoadingLevel LOAD_GAME;
   ResourceLoadingLevel LEVEL;
   ResourceLoadingLevel MAX_LEVEL;
   ResourceLoadingLevel LOAD_ALL;
   ResourceLoadingLevel * RESOURCE_LOADING_LEVEL_ARRAY;

   void jfields_ResourceLoadingLevelFactory()
   {
    this.LOAD_EARLY = (ResourceLoadingLevel { }).jinit_ResourceLoadingLevel_2(JR_lit("Load Early"), Integer_MAX_VALUE);
    this.LOAD_TOUCH = (ResourceLoadingLevel { }).jinit_ResourceLoadingLevel_2(JR_lit("Load Touch"), Integer_MAX_VALUE - 1);
    this.LOAD_GAME = (ResourceLoadingLevel { }).jinit_ResourceLoadingLevel_2(JR_lit("Load Game"), Integer_MAX_VALUE - 2);
    this.LEVEL = (ResourceLoadingLevel { }).jinit_ResourceLoadingLevel_2(JR_lit("Level"), Integer_MAX_VALUE - 99);
    this.MAX_LEVEL = (ResourceLoadingLevel { }).jinit_ResourceLoadingLevel_2(JR_lit("Max Level"), Integer_MAX_VALUE - 100);
    this.LOAD_ALL = (ResourceLoadingLevel { }).jinit_ResourceLoadingLevel_2(JR_lit("Load All"), -1);
    this.RESOURCE_LOADING_LEVEL_ARRAY = ((ResourceLoadingLevel *) JR_arrayOfRef(6, this.LOAD_ALL, this.MAX_LEVEL, this.LEVEL, this.LOAD_GAME, this.LOAD_TOUCH, this.LOAD_EARLY));
   }

   ResourceLoadingLevelFactory jinit_ResourceLoadingLevelFactory_0()
   {
      jinit_JObject_0();
      jfields_ResourceLoadingLevelFactory();
      return this;
   }
   virtual JString getLevelString(int level)
   {
      ResourceLoadingLevel jtemp1;
      ResourceLoadingLevel jtemp2;
        { int index; for (index = 0; index < JR_len(this.RESOURCE_LOADING_LEVEL_ARRAY); index++) {
            jtemp1 = this.RESOURCE_LOADING_LEVEL_ARRAY[JR_index((void *)(this.RESOURCE_LOADING_LEVEL_ARRAY), index)];
            if (level == jtemp1.getLevel()) {
                jtemp2 = this.RESOURCE_LOADING_LEVEL_ARRAY[JR_index((void *)(this.RESOURCE_LOADING_LEVEL_ARRAY), index)];
                return jtemp2.getName();
            }
        } }
        return JR_ofInt(level);
   }
};

ResourceLoadingLevelFactory ResourceLoadingLevelFactory_instance;

void ResourceLoadingLevelFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ResourceLoadingLevelFactory_instance = (ResourceLoadingLevelFactory { }).jinit_ResourceLoadingLevelFactory_0();
}

ResourceLoadingLevelFactory ResourceLoadingLevelFactory_getInstance()
{
        return (ResourceLoadingLevelFactory_jclinit(), ResourceLoadingLevelFactory_instance);
}


