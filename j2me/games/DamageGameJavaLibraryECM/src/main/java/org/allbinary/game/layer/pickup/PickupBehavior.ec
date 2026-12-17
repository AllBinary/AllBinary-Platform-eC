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
import "PickupBehaviorInterface"
import "NullUtil"
import "CollidableCompositeLayer"
import "LogUtil"
import "HealthInterfaceCompositeInterface"
import "CommonStrings"
import "PickupProcessorInterface"
import "PickedUpLayerInterfaceFactoryInterface"
import "PickedUpLayerType"
import "PickedUpLayerTypeFactory"
import "CollidableDestroyableDamageableLayer"
import "CountedPickedUpLayerInterfaceFactoryInterface"
import "PreLogUtil"
import "PickedUpLayerInterface"
import "CountedLayerInterfaceFactoryPart"
import "PartInterface"
import "CountedPickedUpLayerInterfaceFactory"

public class PickupBehavior : JObject
{
public:
   LogUtil logUtil;
   int countedIndex;
   CollidableCompositeLayer ownerLayerInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PickupBehaviorInterface") || JObject::jimplements(jname);
   }

   void jfields_PickupBehavior()
   {
    this.logUtil = LogUtil_getInstance();
   }
   PickupBehavior jinit_PickupBehavior_2(CollidableCompositeLayer ownerLayerInterface, int countedIndex)
   {
      jinit_JObject_0();
      jfields_PickupBehavior();
      {
        this.ownerLayerInterface = ownerLayerInterface;
        this.countedIndex = countedIndex;
      }
      return this;
   }
   virtual void doPickup(JObject pickupProcessorInterface)
   {
      Health jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject healthInterfaceCompositeInterface;
            healthInterfaceCompositeInterface = ((JObject)(this.ownerLayerInterface));
            jtemp3 = ((Health)((void * (*)(void *))JR_method(healthInterfaceCompositeInterface, "getHealthInterface"))(healthInterfaceCompositeInterface));
            if (jtemp3.isAlive()) {
                ((void (*)(void *, void *))JR_method(pickupProcessorInterface, "process"))(pickupProcessorInterface, this.ownerLayerInterface);
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("doPickup"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void doPickupLayer(JObject pickupLayerInterface)
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JObject pickedUpLayerInterfaceFactoryInterface;
            PickedUpLayerType pickedUpLayerType;
            PickedUpLayerTypeFactory pickedUpLayerTypeFactory;
            pickedUpLayerInterfaceFactoryInterface = ((JObject)((void * (*)(void *))JR_method(pickupLayerInterface, "getPickedUpLayerInterfaceFactoryInterface"))(pickupLayerInterface));
            pickedUpLayerType = ((PickedUpLayerType)((void * (*)(void *))JR_method(pickedUpLayerInterfaceFactoryInterface, "getPickedUpLayerType"))(pickedUpLayerInterfaceFactoryInterface));
            pickedUpLayerTypeFactory = PickedUpLayerTypeFactory_getInstance();
            if (pickedUpLayerType == pickedUpLayerTypeFactory.BEAM || pickedUpLayerType == pickedUpLayerTypeFactory.MINE || pickedUpLayerType == pickedUpLayerTypeFactory.PROJECTILE || pickedUpLayerType == pickedUpLayerTypeFactory.ENHANCEMENT) {
                this.add(((JObject)(pickedUpLayerInterfaceFactoryInterface)));
            } else if (((PickedUpLayerType)((void * (*)(void *))JR_method(pickedUpLayerInterfaceFactoryInterface, "getPickedUpLayerType"))(pickedUpLayerInterfaceFactoryInterface)) == pickedUpLayerTypeFactory.PART) {
                CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer;
                collidableDestroyableDamageableLayer = ((CollidableDestroyableDamageableLayer)(this.ownerLayerInterface));
                collidableDestroyableDamageableLayer.addPart(pickedUpLayerInterfaceFactoryInterface);
            } else if (pickedUpLayerType == pickedUpLayerTypeFactory.NONE) {
            } else {
                JObject pickupProcessorInterface;
                pickupProcessorInterface = ((JObject)(pickedUpLayerInterfaceFactoryInterface));
                this.doPickup(pickupProcessorInterface);
            }
            ((void (*)(void *))JR_method(pickupLayerInterface, "setPickedUp"))(pickupLayerInterface);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            PreLogUtil_putOE(commonStrings.EXCEPTION, this, JR_lit("doPickup"), e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual void add(JObject countedPickedUpLayerInterfaceFactoryInterface)
   {
        int partIndex;
        partIndex = ((int (*)(void *))JR_method(countedPickedUpLayerInterfaceFactoryInterface, "getId"))(countedPickedUpLayerInterfaceFactoryInterface) + this.countedIndex;
        this.addAt(countedPickedUpLayerInterfaceFactoryInterface, partIndex);
   }
   virtual void addAt(JObject countedPickedUpLayerInterfaceFactoryInterface, int partIndex)
   {
        CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer;
        CountedLayerInterfaceFactoryPart countedLayerInterfaceFactory;
        collidableDestroyableDamageableLayer = ((CollidableDestroyableDamageableLayer)(this.ownerLayerInterface));
        countedLayerInterfaceFactory = ((CountedLayerInterfaceFactoryPart)(collidableDestroyableDamageableLayer.getPartInterfaceArray()[partIndex]));
        countedLayerInterfaceFactory.setTotal(countedLayerInterfaceFactory.getTotal() + ((int (*)(void *))JR_method(countedPickedUpLayerInterfaceFactoryInterface, "getTotal"))(countedPickedUpLayerInterfaceFactoryInterface));
   }
   virtual CountedLayerInterfaceFactoryPart getFirstAvailableCountedLayerInterfaceFactory(PickedUpLayerType * pickedUpLayerTypeArray)
   {
        CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer;
        JObject * partInterfaceArray;
        int size;
        CountedLayerInterfaceFactoryPart nextCountedLayerInterfaceFactory;
        CountedPickedUpLayerInterfaceFactory countedPickedUpLayerInterfaceFactory;
        collidableDestroyableDamageableLayer = ((CollidableDestroyableDamageableLayer)(this.ownerLayerInterface));
        partInterfaceArray = (void *)(collidableDestroyableDamageableLayer.getPartInterfaceArray());
        size = JR_len(partInterfaceArray);
        nextCountedLayerInterfaceFactory = null;
        countedPickedUpLayerInterfaceFactory = null;
        { int index; for (index = this.countedIndex; index < size; index++) {
            nextCountedLayerInterfaceFactory = ((CountedLayerInterfaceFactoryPart)(collidableDestroyableDamageableLayer.getPartInterfaceArray()[index]));
            countedPickedUpLayerInterfaceFactory = nextCountedLayerInterfaceFactory.getCountedPickedUpLayerInterfaceFactory();
            
            { int index2; for (index2 = JR_len(pickedUpLayerTypeArray); --index2 >= 0; ) {
                if (countedPickedUpLayerInterfaceFactory.getPickedUpLayerType() == pickedUpLayerTypeArray[JR_index((void *)(pickedUpLayerTypeArray), index2)]) {
                    if (nextCountedLayerInterfaceFactory.getTotal() > 0) {
                        return nextCountedLayerInterfaceFactory;
                    }
                }
            } }
        } }
        return (CountedLayerInterfaceFactoryPart_jclinit(), CountedLayerInterfaceFactoryPart_NULL_COUNTED_LAYER_INTERFACE_FACTORY);
   }
   virtual CountedLayerInterfaceFactoryPart getCountedLayerInterfaceFactoryForSlot(int slotIndex)
   {
        int currentSlot;
        CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer;
        JObject * partInterfaceArray;
        int size;
        CountedLayerInterfaceFactoryPart nextCountedLayerInterfaceFactory;
        currentSlot = 0;
        collidableDestroyableDamageableLayer = ((CollidableDestroyableDamageableLayer)(this.ownerLayerInterface));
        partInterfaceArray = (void *)(collidableDestroyableDamageableLayer.getPartInterfaceArray());
        size = JR_len(partInterfaceArray);
        nextCountedLayerInterfaceFactory = null;
        { int index; for (index = this.countedIndex; index < size; index++) {
            nextCountedLayerInterfaceFactory = ((CountedLayerInterfaceFactoryPart)(collidableDestroyableDamageableLayer.getPartInterfaceArray()[index]));
            if (nextCountedLayerInterfaceFactory.getTotal() > 0) {
                if (currentSlot == slotIndex) {
                    return nextCountedLayerInterfaceFactory;
                } else {
                    currentSlot++;
                }
            }
        } }
        return (CountedLayerInterfaceFactoryPart_jclinit(), CountedLayerInterfaceFactoryPart_NULL_COUNTED_LAYER_INTERFACE_FACTORY);
   }
   virtual int getCountedIndex()
   {
        return this.countedIndex;
   }
};

JObject PickupBehavior_NULL_PICKUP_BEHAVIOR;

void PickupBehavior_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   PickupBehavior_NULL_PICKUP_BEHAVIOR = jtemp1.NULL_OBJECT;
}

PickupBehavior PickupBehavior_getNullInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((PickupBehavior_jclinit(), PickupBehavior_NULL_PICKUP_BEHAVIOR) == jtemp2.NULL_OBJECT) {
            PickupBehavior_NULL_PICKUP_BEHAVIOR = (PickupBehavior { }).jinit_PickupBehavior_2(CollidableCompositeLayer_getNullInstance(), 0);
        }
        return ((PickupBehavior)((PickupBehavior_jclinit(), PickupBehavior_NULL_PICKUP_BEHAVIOR)));
}


