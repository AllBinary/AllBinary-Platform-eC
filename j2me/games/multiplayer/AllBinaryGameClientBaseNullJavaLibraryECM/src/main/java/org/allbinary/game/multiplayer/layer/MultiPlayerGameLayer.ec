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
// package org.allbinary.game.multiplayer.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CollidableDestroyableDamageableLayer"
import "MultiPlayerGameLayerInterface"
import "RemoteInfo"
import "Group"
import "Rectangle"
import "ViewPositionBase"
import "MultiplayerBehavior"

public class MultiPlayerGameLayer : CollidableDestroyableDamageableLayer
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "MultiPlayerGameLayerInterface") || CollidableDestroyableDamageableLayer::jimplements(jname);
   }
   MultiPlayerGameLayer jinit_MultiPlayerGameLayer_5(RemoteInfo remoteInfo, Group * groupInterface, JString name, Rectangle layerInfo, ViewPositionBase viewPosition)
   {
      {
        jinit_CollidableDestroyableDamageableLayer_4((void *)(groupInterface), name, layerInfo, viewPosition);
      }
      return this;
   }
   virtual MultiplayerBehavior getMultiplayerBehavior()
   {
        return (MultiplayerBehavior_jclinit(), MultiplayerBehavior_NULL_MULTIPLAYER_BEHAVIOR);
   }
   virtual void setPingInfo(bool show)
   {
   }
   virtual void setFiring(short firing)
   {
   }
   virtual short getFiring()
   {
        return 0;
   }
};


void MultiPlayerGameLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


