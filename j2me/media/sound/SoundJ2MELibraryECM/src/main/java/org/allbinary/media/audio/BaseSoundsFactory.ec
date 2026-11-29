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
// package org.allbinary.media.audio
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "SoundsFactoryInterface"
import "Sound"

public class BaseSoundsFactory : JObject
{
public:
   bool initialized;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "SoundsFactoryInterface") || JObject::jimplements(jname);
   }

   BaseSoundsFactory jinit_BaseSoundsFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void init()
   {
   }
   virtual Sound * getSoundInterfaceArray()
   {
        return ((Sound *) JR_newArray(sizeof(Sound), 0));
   }
   virtual void setInitialized(bool initialized)
   {
        this.initialized = initialized;
   }
   virtual bool isInitialized()
   {
        return this.initialized;
   }
};


void BaseSoundsFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


