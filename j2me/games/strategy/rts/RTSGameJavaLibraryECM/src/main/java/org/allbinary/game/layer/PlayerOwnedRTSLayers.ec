/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListD"
import "BasicArrayList"
import "StringMaker"

public class PlayerOwnedRTSLayers : JObject
{
public:
   BasicArrayList rtsLayerList;

   void jfields_PlayerOwnedRTSLayers()
   {
    this.rtsLayerList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }

   PlayerOwnedRTSLayers jinit_PlayerOwnedRTSLayers_0()
   {
      jinit_JObject_0();
      jfields_PlayerOwnedRTSLayers();
      return this;
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("All: "));
        stringBuffer.appendint(this.rtsLayerList.size());
        return stringBuffer.toString();
   }
};


void PlayerOwnedRTSLayers_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


