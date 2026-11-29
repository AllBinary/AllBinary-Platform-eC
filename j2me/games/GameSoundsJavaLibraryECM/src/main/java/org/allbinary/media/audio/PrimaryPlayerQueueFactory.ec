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
import "PlayerQueue"

public class PrimaryPlayerQueueFactory : JObject
{
public:

   PrimaryPlayerQueueFactory jinit_PrimaryPlayerQueueFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};

PlayerQueue PrimaryPlayerQueueFactory_SINGLETON;

void PrimaryPlayerQueueFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PrimaryPlayerQueueFactory_SINGLETON = (PlayerQueue { }).jinit_PlayerQueue_1(4);
}

PlayerQueue PrimaryPlayerQueueFactory_getInstance()
{
        return (PrimaryPlayerQueueFactory_jclinit(), PrimaryPlayerQueueFactory_SINGLETON);
}


