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
// package org.allbinary.game.layer.pickup
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PickupLayer"
import "RemoteInfo"
import "CountedPickedUpLayerInterfaceFactory"
import "NullAnimationFactory"
import "Rectangle"
import "PointFactory"
import "TileLayerPositionIntoViewPosition"
import "ViewPositionEventHandler"
import "AllBinaryLayer"
import "AllBinaryTiledLayer"

public class RaceTrackPickupLayer : PickupLayer
{
public:
   ViewPositionEventHandler viewPositionEventHandler;

   void jfields_RaceTrackPickupLayer()
   {
    this.viewPositionEventHandler = ViewPositionEventHandler_getInstance();
   }
   RaceTrackPickupLayer jinit_RaceTrackPickupLayer_0()
   {
      NullAnimationFactory jtemp1;
      PointFactory jtemp2;
      {
        jtemp2 = PointFactory_getInstance();
        jtemp1 = NullAnimationFactory_getFactoryInstance();
        jinit_PickupLayer_7((RaceTrackPickupLayer_jclinit(), RaceTrackPickupLayer_NAME), (RemoteInfo_jclinit(), RemoteInfo_REMOTE_INFO), 0, (CountedPickedUpLayerInterfaceFactory_jclinit(), CountedPickedUpLayerInterfaceFactory_NULL_COUNTED_PICKUP_LAYER_FACTORY), jtemp1.getInstance1(0), (Rectangle { }).jinit_Rectangle_3(jtemp2.ZERO_ZERO, 0, 0), (TileLayerPositionIntoViewPosition { }).jinit_TileLayerPositionIntoViewPosition_0());
        jfields_RaceTrackPickupLayer();
      }
      return this;
   }
   virtual void setTiledLayer(AllBinaryTiledLayer tiledLayer)
   {
        TileLayerPositionIntoViewPosition viewPosition;
        viewPosition = ((TileLayerPositionIntoViewPosition)(this.getViewPosition()));
        viewPosition.setTiledLayer(tiledLayer);
        this.viewPositionEventHandler.addListener(((AllBinaryLayer)(this)));
   }
   virtual void setDestroyed(bool destroyed)
   {
        PickupLayer::setDestroyed(destroyed);
        if (this.isDestroyed()) {
            this.viewPositionEventHandler.removeListener(this);
        }
   }
};

JString RaceTrackPickupLayer_NAME;

void RaceTrackPickupLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RaceTrackPickupLayer_NAME = JR_lit("RaceTrackPickupLayer");
}


