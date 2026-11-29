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
// package org.allbinary.game.ag.ai.scroller
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PacePatrolAI"
import "TerrainEventListener"
import "AngleFactory"
import "MathAngle"
import "BasicTerrainInfo"
import "TerrainEventHandler"
import "TerrainEventCircularStaticPool"
import "ABHashtable"
import "AllBinaryLayer"
import "GameInput"
import "BasicArrayList"
import "TerrainEvent"

public class TerrainPatrolAI : PacePatrolAI
{
public:
   TerrainEventListener terrainEventListener;
   MathAngle DOWN;
   BasicTerrainInfo CLIFF;

   void jfields_TerrainPatrolAI()
   {
      AngleFactory jtemp1;
    this.terrainEventListener = (TerrainEventListener { }).jinit_TerrainEventListener_0();
    jtemp1 = AngleFactory_getInstance();
    this.DOWN = jtemp1.DOWN;
    this.CLIFF = (BasicTerrainInfo { }).jinit_BasicTerrainInfo_1(this.DOWN);
   }
   TerrainPatrolAI jinit_TerrainPatrolAI_3(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      TerrainEventHandler jtemp2;
      TerrainEventCircularStaticPool jtemp3;
      {
        jinit_PacePatrolAI_3(hashtable, ownerLayerInterface, gameInput);
        jfields_TerrainPatrolAI();
        jtemp2 = TerrainEventHandler_getInstance1(ownerLayerInterface);
        jtemp2.addListener(this.terrainEventListener);
        jtemp3 = TerrainEventCircularStaticPool_getInstance();
        this.terrainEventListener.onTerrainEvent(jtemp3.getNext(this.CLIFF));
      }
      return this;
   }
   virtual void update()
   {
        PacePatrolAI::update();
        this.changeDirectionIfCliffReached();
   }
   void changeDirectionIfCliffReached()
   {
        BasicArrayList list;
        int size;
        list = this.terrainEventListener.getList();
        size = list.size();
        { int index; for (index = 0; index < size; index++) {
            TerrainEvent terrainEvent;
            BasicTerrainInfo basicTerrainInfo;
            MathAngle angle;
            terrainEvent = ((TerrainEvent)(list.removeAt(index)));
            basicTerrainInfo = terrainEvent.getBasicTerrainInfo();
            angle = basicTerrainInfo.getAngle();
            if (angle == this.DOWN) {
                this.nextDirection();
                if (!this.isFollowLimitedByTerrain) {
                    this.logUtil.putF(JR_lit("Following Limited"), this, JR_lit("onTerrainEvent"));
                    this.isFollowLimitedByTerrain = true;
                }
            }
        } }
   }
};


void TerrainPatrolAI_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


