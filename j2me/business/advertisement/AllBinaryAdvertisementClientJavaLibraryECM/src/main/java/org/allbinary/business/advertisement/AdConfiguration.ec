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
// package org.allbinary.business.advertisement
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Direction"
import "GameState"

public class AdConfiguration : JObject
{
public:
   JString INNERACTIVE;
   JString LEADBOLT;
   JString ADMOB;
   AdConfiguration jinit_AdConfiguration_1(JObject * advertIdArray)
   {
      jinit_JObject_0();
      {
        this.INNERACTIVE = ((JString)(advertIdArray[JR_index((void *)(advertIdArray), 0)]));
        this.ADMOB = ((JString)(advertIdArray[JR_index((void *)(advertIdArray), 1)]));
        this.LEADBOLT = ((JString)(advertIdArray[JR_index((void *)(advertIdArray), 2)]));
      }
      return this;
   }
   virtual Direction * getValidAdSpots()
   {
        return ((Direction *) JR_newArray(sizeof(Direction), 0));
   }
   virtual void process(GameState gameState)
   {
   }
   virtual void processDemo(int state)
   {
   }
   virtual void setShowAds()
   {
   }
   virtual void setToggleAds(bool showAds)
   {
   }
   virtual bool isShowAds()
   {
        return true;
   }
};


void AdConfiguration_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


