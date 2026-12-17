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
// package org.allbinary.game.layer.special
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CollidableCompositeLayer"
import "DestroyableInterface"
import "DamageableInterface"
import "PickupCompositeInterface"
import "SpecialGameInputInterface"
import "NullUtil"
import "BasicGroupFactory"
import "StringUtil"
import "RectangleFactory"
import "ViewPositionBase"
import "Group"
import "PartInterfaceUtil"
import "PartInterface"
import "PickupBehavior"
import "AllBinaryGameLayerManager"
import "CollidableNeverCollideBehaviorFactory"
import "Rectangle"
import "Graphics"
import "AllBinaryLayerManager"
import "GameKeyEvent"
import "DestroyedEvent"
import "PickedUpLayerInterfaceFactoryInterface"
import "CommonSeps"
import "PositionStrings"
import "StringMaker"

public class CollidableDestroyableDamageableLayer : CollidableCompositeLayer
{
public:
   Group * groupInterface;
   bool readyForExplosion;
   int initWidth;
   int initHeight;
   int initX;
   int initY;
   int initZ;
   JObject * partInterfaceArrayP;
   PickupBehavior pickupBehavior;
   AllBinaryGameLayerManager allBinaryGameLayerManagerP;
   bool isDraggable;
   bool isDragged;
   bool isDropped;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DestroyableInterface") || !strcmp(jname, "DamageableInterface") || !strcmp(jname, "PickupCompositeInterface") || !strcmp(jname, "SpecialGameInputInterface") || !strcmp(jname, "NamedInterface") || !strcmp(jname, "PaintableInterface") || CollidableCompositeLayer::jimplements(jname);
   }

   void jfields_CollidableDestroyableDamageableLayer()
   {
    this.partInterfaceArrayP = (void *)(PartInterfaceUtil_getZeroArray());
    this.allBinaryGameLayerManagerP = AllBinaryGameLayerManager_getNullInstance();
    this.isDraggable = false;
    this.isDragged = false;
    this.isDropped = false;
   }
   CollidableDestroyableDamageableLayer jinit_CollidableDestroyableDamageableLayer_4(Group * groupInterface, JString name, Rectangle layerInfo, ViewPositionBase viewPosition)
   {
      {
        jinit_CollidableCompositeLayer_4(name, layerInfo, viewPosition, CollidableNeverCollideBehaviorFactory_getInstance());
        jfields_CollidableDestroyableDamageableLayer();
        this.initWidth = layerInfo.getWidth();
        this.initHeight = layerInfo.getHeight();
        this.groupInterface = groupInterface;
        this.pickupBehavior = PickupBehavior_getNullInstance();
      }
      return this;
   }
   virtual void initPosition()
   {
        this.setPosition(this.initX, this.initY, this.initZ);
   }
   virtual void initPositionXYZ(int x, int y, int z)
   {
        this.initX = x;
        this.initY = y;
        this.initZ = z;
   }
   virtual void paint(Graphics graphics)
   {
        CollidableCompositeLayer::paint(graphics);
   }
   virtual void damage(int damage, int damageType)
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual int getDamage(int damageType)
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual bool isDestroyed()
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual Group * getGroupInterface()
   {
        return this.groupInterface;
   }
   virtual void setGroupInterface(Group * teamInterface)
   {
        this.groupInterface = teamInterface;
   }
   virtual void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
   {
        this.allBinaryGameLayerManagerP = allBinaryGameLayerManager;
        if (this.allBinaryGameLayerManagerP == null) {
            JR_throw((RuntimeException { }).jinit_RuntimeException_0());
        }
   }
   virtual bool isReadyForExplosion()
   {
        return this.readyForExplosion;
   }
   virtual void setReadyForExplosion(bool isReadyForExplosion)
   {
        this.readyForExplosion = isReadyForExplosion;
   }
   virtual int getInitWidth()
   {
        return this.initWidth;
   }
   virtual int getInitHeight()
   {
        return this.initHeight;
   }
   virtual int getInitX()
   {
        return this.initX;
   }
   virtual int getInitY()
   {
        return this.initY;
   }
   virtual void up()
   {
   }
   virtual void down()
   {
   }
   virtual void right()
   {
   }
   virtual void left()
   {
   }
   virtual void strafeLeft()
   {
   }
   virtual void strafeRight()
   {
   }
   virtual void fire(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
   {
   }
   virtual void special1(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
   {
   }
   virtual void special2(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
   {
   }
   virtual void special3(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
   {
   }
   virtual void special4(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
   {
   }
   virtual void special5(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
   {
   }
   virtual void upAnalog(int yAnalogValue)
   {
   }
   virtual void downAnalog(int yAnalogValue)
   {
   }
   virtual void rightAnalog(int xAnalogValue)
   {
   }
   virtual void leftAnalog(int xAnalogValue)
   {
   }
   virtual void rightTrigger(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent, int xAnalogValue)
   {
   }
   virtual void leftTrigger(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent, int xAnalogValue)
   {
   }
   virtual void onDestroyed(DestroyedEvent destroyedEvent)
   {
   }
   virtual PickupBehavior getPickupBehavior()
   {
        return this.pickupBehavior;
   }
   virtual void setPickupBehavior(PickupBehavior pickupBehavior)
   {
        this.pickupBehavior = pickupBehavior;
   }
   virtual void addPart(JObject pickedUpLayerInterfaceFactoryInterface)
   {
   }
   virtual void setPartInterfaceArray(JObject * partInterfaceArray)
   {
        this.partInterfaceArrayP = partInterfaceArray;
   }
   virtual JObject * getPartInterfaceArray()
   {
        return this.partInterfaceArrayP;
   }
   virtual void toStringAppend(StringMaker stringBuffer)
   {
      Group jtemp5;
        CommonSeps commonSeps;
        PositionStrings positionStrings;
        Group * groupInterfaceArray;
        int size;
        PickupBehavior pickupBehavior;
        commonSeps = CommonSeps_getInstance();
        positionStrings = PositionStrings_getInstance();
        CollidableCompositeLayer::toStringAppend(stringBuffer);
        stringBuffer.append(commonSeps.NEW_LINE);
        groupInterfaceArray = (void *)(this.getGroupInterface());
        size = JR_len(groupInterfaceArray);
        { int index; for (index = 0; index < size; index++) {
            jtemp5 = groupInterfaceArray[JR_index((void *)(groupInterfaceArray), index)];
            stringBuffer.append(jtemp5.toString());
            stringBuffer.append(commonSeps.COMMA);
        } }
        pickupBehavior = this.getPickupBehavior();
        if (pickupBehavior != null) {
            stringBuffer.append(commonSeps.NEW_LINE);
            stringBuffer.append(pickupBehavior.toString());
        }
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append((CollidableDestroyableDamageableLayer_jclinit(), CollidableDestroyableDamageableLayer_READYFOREXPLOSION));
        stringBuffer.appendboolean(this.readyForExplosion);
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(this.commonStrings.INIT);
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(positionStrings.X_LABEL);
        stringBuffer.appendint(this.initX);
        stringBuffer.append(positionStrings.Y_LABEL);
        stringBuffer.appendint(this.initX);
        stringBuffer.append(positionStrings.Z_LABEL);
        stringBuffer.appendint(this.initZ);
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        this.toStringAppend(stringBuffer);
        return stringBuffer.toString();
   }
};

JObject CollidableDestroyableDamageableLayer_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER;
JString CollidableDestroyableDamageableLayer_READYFOREXPLOSION;

void CollidableDestroyableDamageableLayer_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   CollidableDestroyableDamageableLayer_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER = jtemp1.NULL_OBJECT;
   
   CollidableDestroyableDamageableLayer_READYFOREXPLOSION = JR_lit("ReadyForExplosion: ");
}

CollidableDestroyableDamageableLayer CollidableDestroyableDamageableLayer_getNullInstance()
{
      NullUtil jtemp2;
      BasicGroupFactory jtemp3;
      StringUtil jtemp4;
        jtemp2 = NullUtil_getInstance();
        if ((CollidableDestroyableDamageableLayer_jclinit(), CollidableDestroyableDamageableLayer_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER) == jtemp2.NULL_OBJECT) {
            jtemp3 = BasicGroupFactory_getInstance();
            jtemp4 = StringUtil_getInstance();
            CollidableDestroyableDamageableLayer_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER = (CollidableDestroyableDamageableLayer { }).jinit_CollidableDestroyableDamageableLayer_4((void *)(jtemp3.NONE_ARRAY), jtemp4.EMPTY_STRING, (RectangleFactory_jclinit(), RectangleFactory_SINGLETON), (ViewPositionBase_jclinit(), ViewPositionBase_NULL_VIEW_POSITION));
        }
        return ((CollidableDestroyableDamageableLayer)((CollidableDestroyableDamageableLayer_jclinit(), CollidableDestroyableDamageableLayer_NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER)));
}


