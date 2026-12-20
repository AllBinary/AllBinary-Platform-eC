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
// package org.allbinary.media.audio
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "SoundStrings"
import "SoundsFactoryInterface"
import "CommonLabels"
import "ProgressCanvasFactory"
import "ProgressCanvas"
import "Sound"
import "SmallIntegerSingletonFactory"
import "StringMaker"
import "Player"

public class Sounds : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   SoundStrings soundStrings;
   JObject soundsFactoryInterface;

   void jfields_Sounds()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.soundStrings = SoundStrings_getInstance();
   }
   Sounds jinit_Sounds_1(JObject soundsFactoryInterface)
   {
      jinit_JObject_0();
      jfields_Sounds();
      {
        this.soundsFactoryInterface = soundsFactoryInterface;
      }
      return this;
   }
   virtual void init()
   {
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
        CommonLabels commonLabels;
        ProgressCanvas progressCanvas;
        Sound * soundInterfaceArray;
        SmallIntegerSingletonFactory smallIntegerSingletonFactory;
        Integer indexInteger;
        JString indexString;
        StringMaker stringBuffer;
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT);
        commonLabels = CommonLabels_getInstance();
        progressCanvas = ProgressCanvasFactory_getInstance();
        ((void (*)(void *))JR_method(this.soundsFactoryInterface, "init"))(this.soundsFactoryInterface);
        soundInterfaceArray = (void *)(((Sound *)((void * (*)(void *))JR_method(this.soundsFactoryInterface, "getSoundInterfaceArray"))(this.soundsFactoryInterface)));
        smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
        indexInteger = null;
        indexString = null;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        { int i; for (i = 0; i < JR_len(soundInterfaceArray); i++) {
            Sound soundInterface;
            soundInterface = soundInterfaceArray[JR_index((void *)(soundInterfaceArray), i)];
            if (soundInterface != null) {
                indexInteger = smallIntegerSingletonFactory.getAt(i);
                indexString = indexInteger.toString();
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append(commonLabels.INDEX_LABEL);
                stringBuffer.append(indexString);
                stringBuffer.append(this.soundStrings.SOUND);
                
                stringBuffer.append(JR_getClass(soundInterface).getName());
                this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.INIT);
                soundInterface.init();
                jtemp4 = (StringMaker { }).jinit_StringMaker_0();
                jtemp3 = jtemp4.append(this.soundStrings.INIT_SOUND);
                jtemp2 = jtemp3.append(indexString);
                progressCanvas.addNormalPortion(100, jtemp2.toString());
            }
        } }
        ((void (*)(void *, bool))JR_method(this.soundsFactoryInterface, "setInitialized"))(this.soundsFactoryInterface, true);
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.INIT);
   }
   virtual void stopAll()
   {
      Sound jtemp5;
        Sound * soundInterfaceArray;
        ProgressCanvas progressCanvas;
        JObject player;
        this.logUtil.putF(this.commonStrings.START, this, this.soundStrings.STOP_ALL);
        soundInterfaceArray = (void *)(((Sound *)((void * (*)(void *))JR_method(this.soundsFactoryInterface, "getSoundInterfaceArray"))(this.soundsFactoryInterface)));
        progressCanvas = ProgressCanvasFactory_getInstance();
        player = null;
        { int index; for (index = 0; index < JR_len(soundInterfaceArray); index++) {
            if (soundInterfaceArray[JR_index((void *)(soundInterfaceArray), index)] != null) {
                jtemp5 = soundInterfaceArray[JR_index((void *)(soundInterfaceArray), index)];
                player = jtemp5.getPlayerP();
                if (player != null) {
                    ((void (*)(void *))JR_method(player, "stop_0"))(player);
                    progressCanvas.addPortion(100, this.soundStrings.STOPPING_SOUND, index);
                }
            }
        } }
   }
   virtual void closeAll()
   {
      Sound jtemp6;
        Sound * soundInterfaceArray;
        ProgressCanvas progressCanvas;
        JObject player;
        this.logUtil.putF(this.commonStrings.START, this, this.soundStrings.CLOSE_ALL);
        soundInterfaceArray = (void *)(((Sound *)((void * (*)(void *))JR_method(this.soundsFactoryInterface, "getSoundInterfaceArray"))(this.soundsFactoryInterface)));
        progressCanvas = ProgressCanvasFactory_getInstance();
        player = null;
        { int index; for (index = 0; index < JR_len(soundInterfaceArray); index++) {
            if (soundInterfaceArray[JR_index((void *)(soundInterfaceArray), index)] != null) {
                jtemp6 = soundInterfaceArray[JR_index((void *)(soundInterfaceArray), index)];
                player = jtemp6.getPlayerP();
                if (player != null) {
                    ((void (*)(void *))JR_method(player, "close_0"))(player);
                    progressCanvas.addPortion(100, this.soundStrings.CLOSING_SOUND, index);
                }
            }
        } }
   }
};


void Sounds_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


