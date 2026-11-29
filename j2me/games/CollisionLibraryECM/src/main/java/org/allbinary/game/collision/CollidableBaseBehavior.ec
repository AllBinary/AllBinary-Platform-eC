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
// package org.allbinary.game.collision
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CollidableInterface"
import "LogUtil"
import "CommonStrings"
import "LayerCollisionUtil"
import "CollidableCompositeLayer"
import "StringMaker"
import "CommonLabels"
import "AllBinaryLayer"
import "CollidableInterfaceCompositeInterface"
import "Graphics"
import "CollisionTypeFactory"
import "CollisionType"

public class CollidableBaseBehavior : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   LayerCollisionUtil layerCollisionUtil;
   bool collidable;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CollidableInterface") || !strcmp(jname, "NamedInterface") || JObject::jimplements(jname);
   }

   void jfields_CollidableBaseBehavior()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.layerCollisionUtil = LayerCollisionUtil_getInstance();
    this.collidable = true;
   }
   CollidableBaseBehavior jinit_CollidableBaseBehavior_1(bool collidable)
   {
      jinit_JObject_0();
      jfields_CollidableBaseBehavior();
      {
        this.collidable = collidable;
      }
      return this;
   }
   virtual void update()
   {
   }
   virtual JString getName()
   {
        
        return JR_getClass(this).getName();
   }
   virtual void setCollidable(bool collidable)
   {
        this.collidable = collidable;
   }
   virtual bool isCollidable(CollidableCompositeLayer ownerLayer)
   {
        return this.collidable;
   }
   virtual void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer allbinaryCollidableLayer)
   {
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      CommonLabels jtemp6;
        jtemp6 = CommonLabels_getInstance();
        jtemp5 = (StringMaker { }).jinit_StringMaker_0();
        
        jtemp4 = jtemp5.append(this.commonStrings.NOT_IMPLEMENTED);
        jtemp3 = jtemp4.append(jtemp6.COLON_SEP);
        jtemp2 = jtemp3.append(JR_getClass(this).getName());
        JR_throw((Exception { }).jinit_Exception_1(jtemp2.toString()));
   }
   virtual bool isCollision(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
   {
        return this.layerCollisionUtil.isCollision(ownerLayer, collisionLayer);
   }
   virtual bool isCollisionInterface(CollidableCompositeLayer ownerLayer, JObject collidableInterfaceCompositeInterface)
   {
        return this.layerCollisionUtil.isCollision(ownerLayer, ((AllBinaryLayer)(collidableInterfaceCompositeInterface)));
   }
   virtual void collideInterface(CollidableCompositeLayer ownerLayer, JObject collidableInterfaceCompositeInterface)
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual void paint(CollidableCompositeLayer ownerLayer, Graphics graphics)
   {
   }
   virtual CollisionType getCollisionTypeWith(AllBinaryLayer layerInterface)
   {
      CollisionTypeFactory jtemp8;
        jtemp8 = CollisionTypeFactory_getInstance();
        return jtemp8.NONE;
   }
};


void CollidableBaseBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


