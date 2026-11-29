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

public class ResourceLoadingLevel : JObject
{
public:
   JString name;
   int level;
   ResourceLoadingLevel jinit_ResourceLoadingLevel_2(JString name, int level)
   {
      jinit_JObject_0();
      {
        this.name = name;
        this.level = level;
      }
      return this;
   }
   virtual int getLevel()
   {
        return this.level;
   }
   virtual JString getName()
   {
        return this.name;
   }
};


void ResourceLoadingLevel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


