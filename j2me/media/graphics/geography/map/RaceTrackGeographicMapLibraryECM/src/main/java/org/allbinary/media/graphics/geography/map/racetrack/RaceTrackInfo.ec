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
// package org.allbinary.media.graphics.geography.map.racetrack
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "RaceTrackFrictionProperties"
import "BasicColor"

public class RaceTrackInfo : JObject
{
public:
   Integer id;
   JString name;
   RaceTrackFrictionProperties raceTrackFrictionProperties;
   BasicColor foregroundBasicColor;
   BasicColor backgroundBasicColor;
   int qualifyTime;
   int worstContinuePosition;
   int totalLaps;
   RaceTrackInfo jinit_RaceTrackInfo_8(Integer id, JString name, RaceTrackFrictionProperties raceTrackFrictionProperties, BasicColor foregroundBasicColor, BasicColor backgroundBasicColor, int qualifyTime, int worstContinuePosition, int totalLaps)
   {
      jinit_JObject_0();
      {
        this.id = id;
        this.name = name;
        this.raceTrackFrictionProperties = raceTrackFrictionProperties;
        this.backgroundBasicColor = backgroundBasicColor;
        this.foregroundBasicColor = foregroundBasicColor;
        this.qualifyTime = qualifyTime;
        this.worstContinuePosition = worstContinuePosition;
        this.totalLaps = totalLaps;
      }
      return this;
   }
   virtual Integer getId()
   {
        return this.id;
   }
   void setId(Integer id)
   {
        this.id = id;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual void setName(JString name)
   {
        this.name = name;
   }
   virtual int getQualifyTime()
   {
        return this.qualifyTime;
   }
   virtual void setQualifyTime(int qualifyTime)
   {
        this.qualifyTime = qualifyTime;
   }
   virtual int getWorstContinuePosition()
   {
        return this.worstContinuePosition;
   }
   virtual void setWorstContinuePosition(int worstContinuePosition)
   {
        this.worstContinuePosition = worstContinuePosition;
   }
   virtual int getTotalLaps()
   {
        return this.totalLaps;
   }
   virtual void setTotalLaps(int totalLaps)
   {
        this.totalLaps = totalLaps;
   }
   virtual BasicColor getForegroundBasicColor()
   {
        return this.foregroundBasicColor;
   }
   virtual void setForegroundBasicColor(BasicColor foregroundBasicColor)
   {
        this.foregroundBasicColor = foregroundBasicColor;
   }
   virtual BasicColor getBackgroundBasicColor()
   {
        return this.backgroundBasicColor;
   }
   virtual void setBackgroundBasicColor(BasicColor backgroundBasicColor)
   {
        this.backgroundBasicColor = backgroundBasicColor;
   }
   virtual RaceTrackFrictionProperties getRaceTrackFrictionProperties()
   {
        return this.raceTrackFrictionProperties;
   }
   virtual void setRaceTrackFrictionProperties(RaceTrackFrictionProperties raceTrackFrictionProperties)
   {
        this.raceTrackFrictionProperties = raceTrackFrictionProperties;
   }
};


void RaceTrackInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


