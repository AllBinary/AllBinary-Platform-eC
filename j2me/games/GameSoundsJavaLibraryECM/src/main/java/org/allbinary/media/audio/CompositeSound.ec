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
import "Sound"
import "PlayerComposite"
import "AllBinaryMediaManager"

public class CompositeSound : Sound
{
public:
   CompositeSound jinit_CompositeSound_1(JString resource)
   {
      {
        jinit_Sound_1(resource);
      }
      return this;
   }
   virtual void init()
   {
        this.setPlayerP((PlayerComposite { }).jinit_PlayerComposite_2(AllBinaryMediaManager_createPlayer_1(this.getResource()), 570));
   }
};


void CompositeSound_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


