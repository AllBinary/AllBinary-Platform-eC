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
// package org.allbinary.game.terrain
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryEventObject"
import "BasicTerrainInfo"
import "StringMaker"

public class TerrainEvent : AllBinaryEventObject
{
public:
   BasicTerrainInfo basicTerrainInfo;

   void jfields_TerrainEvent()
   {
    this.basicTerrainInfo = (BasicTerrainInfo_jclinit(), BasicTerrainInfo_NULL_BASIC_TERRAIN_INFO);
   }
   TerrainEvent jinit_TerrainEvent_1(JObject basicTerrainInfo)
   {
      {
        jinit_AllBinaryEventObject_1(basicTerrainInfo);
        jfields_TerrainEvent();
        this.setBasicTerrainInfo(this.basicTerrainInfo);
      }
      return this;
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("TerrainEvent: \n"));
        stringBuffer.append(JR_lit("LayerInterface: "));
        stringBuffer.append(this.basicTerrainInfo.toString());
        return stringBuffer.toString();
   }
   virtual BasicTerrainInfo getBasicTerrainInfo()
   {
        return this.basicTerrainInfo;
   }
   virtual void setBasicTerrainInfo(BasicTerrainInfo basicTerrainInfo)
   {
        this.basicTerrainInfo = basicTerrainInfo;
   }
   virtual void setBasicTerrainInfoForCircularStaticPool(BasicTerrainInfo basicTerrainInfo)
   {
        this.basicTerrainInfo = basicTerrainInfo;
   }
};


void TerrainEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


