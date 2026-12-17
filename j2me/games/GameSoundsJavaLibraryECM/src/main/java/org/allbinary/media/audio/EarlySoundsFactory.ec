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
import "BaseSoundsFactory"
import "Sound"
import "SelectSound"
import "ErrorSound"

public class EarlySoundsFactory : BaseSoundsFactory
{
public:

   EarlySoundsFactory jinit_EarlySoundsFactory_0()
   {
      jinit_BaseSoundsFactory_0();
      return this;
   }
   virtual Sound * getSoundInterfaceArray()
   {
      int jtemp1;
      int jtemp2;
        Sound * soundInterfaceArray;
        int index;
        soundInterfaceArray = ((Sound *) JR_newArray(sizeof(Sound), 2));
        index = 0;
        jtemp1 = index; index++;
        soundInterfaceArray[JR_index((void *)(soundInterfaceArray), jtemp1)] = SelectSound_getInstance();
        jtemp2 = index; index++;
        soundInterfaceArray[JR_index((void *)(soundInterfaceArray), jtemp2)] = ErrorSound_getInstance();
        return soundInterfaceArray;
   }
};

EarlySoundsFactory EarlySoundsFactory_instance;

void EarlySoundsFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   EarlySoundsFactory_instance = (EarlySoundsFactory { }).jinit_EarlySoundsFactory_0();
}

EarlySoundsFactory EarlySoundsFactory_getInstance()
{
        return (EarlySoundsFactory_jclinit(), EarlySoundsFactory_instance);
}


