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
// package org.allbinary.media.audio
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonStrings"
import "Player"

public class PlayerStateUtil : JObject
{
public:
   CommonStrings commonStrings;
   JString UNREALIZED;
   JString REALIZED;
   JString PREFETCHED;
   JString STARTED;
   JString CLOSED;

   void jfields_PlayerStateUtil()
   {
    this.commonStrings = CommonStrings_getInstance();
    this.UNREALIZED = JR_lit("UNREALIZED");
    this.REALIZED = JR_lit("REALIZED");
    this.PREFETCHED = JR_lit("PREFETCHED");
    this.STARTED = JR_lit("STARTED");
    this.CLOSED = JR_lit("CLOSED");
   }

   PlayerStateUtil jinit_PlayerStateUtil_0()
   {
      jinit_JObject_0();
      jfields_PlayerStateUtil();
      return this;
   }
   virtual JString convert(int state)
   {
        if (state == (Player_jclinit(), Player_UNREALIZED)) {
            return this.UNREALIZED;
        } else if (state == (Player_jclinit(), Player_REALIZED)) {
            return this.REALIZED;
        } else if (state == (Player_jclinit(), Player_PREFETCHED)) {
            return this.PREFETCHED;
        } else if (state == (Player_jclinit(), Player_STARTED)) {
            return this.STARTED;
        } else if (state == (Player_jclinit(), Player_CLOSED)) {
            return this.CLOSED;
        }
        return this.commonStrings.UNKNOWN;
   }
};

PlayerStateUtil PlayerStateUtil_instance;

void PlayerStateUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PlayerStateUtil_instance = (PlayerStateUtil { }).jinit_PlayerStateUtil_0();
}

PlayerStateUtil PlayerStateUtil_getInstance()
{
        return (PlayerStateUtil_jclinit(), PlayerStateUtil_instance);
}


