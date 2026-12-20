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
import "ProgressCanvasFactory"
import "Sounds"
import "SoundsFactoryInterface"
import "TsUtil"
import "Features"
import "GameFeatureFactory"
import "NoPlayer"
import "Manager"
import "ResourceUtil"
import "InputStream"
import "MIDPUtil"
import "AudioContentTypeDataFactory"
import "Player"
import "MediaException"

//NotDeviceSpecificMIDP2JavaLibrary
public class AllBinaryMediaManager : JObject
{
public:
   AllBinaryMediaManager jinit_AllBinaryMediaManager_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString AllBinaryMediaManager_THIS;

void AllBinaryMediaManager_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AllBinaryMediaManager_THIS = JR_lit("AllBinaryMediaManagerNoMIPD2");
}

bool AllBinaryMediaManager_isMuted()
{
        return false;
}

void AllBinaryMediaManager_setMuted(bool aMuted)
{
}

bool AllBinaryMediaManager_update()
{
        return true;
}

void AllBinaryMediaManager_init(JObject soundsFactoryInterface)
{
      ProgressCanvas jtemp1;
      Sounds jtemp2;
        LogUtil logUtil;
        CommonStrings commonString;
        logUtil = LogUtil_getInstance();
        commonString = CommonStrings_getInstance();
        logUtil.putF(commonString.START, (AllBinaryMediaManager_jclinit(), AllBinaryMediaManager_THIS), commonString.INIT);
        jtemp1 = ProgressCanvasFactory_getInstance();
        jtemp1.addNormalPortion(50, JR_lit("Media Manager"));
        jtemp2 = (Sounds { }).jinit_Sounds_1(soundsFactoryInterface);
        jtemp2.init();
}

void AllBinaryMediaManager_shutdown(JObject soundsFactoryInterface)
{
      Sounds jtemp3;
      Sounds jtemp4;
      TsUtil jtemp5;
        jtemp3 = (Sounds { }).jinit_Sounds_1(soundsFactoryInterface);
        jtemp3.stopAll();
        jtemp4 = (Sounds { }).jinit_Sounds_1(soundsFactoryInterface);
        jtemp4.closeAll();
        jtemp5 = TsUtil_getInstance();
        jtemp5.gc();
}

JObject AllBinaryMediaManager_createPlayer(JString resource)
{
      Features jtemp6;
      GameFeatureFactory jtemp7;
      TsUtil jtemp8;
      ResourceUtil jtemp9;
      MIDPUtil jtemp10;
      AudioContentTypeDataFactory jtemp11;
        jtemp7 = GameFeatureFactory_getInstance();
        jtemp6 = Features_getInstance();
        if (jtemp6.isFeature(jtemp7.SOUND)) {
            jtemp8 = TsUtil_getInstance();
            if (jtemp8.compareTo(resource, (Manager_jclinit(), Manager_TONE_DEVICE_LOCATOR)) == 0) {
                return Manager_createPlayer_1_String(resource);
            } else {
                InputStream inputStream;
                jtemp9 = ResourceUtil_getInstance();
                inputStream = jtemp9.getResourceAsStream(resource);
                jtemp11 = AudioContentTypeDataFactory_getInstance();
                jtemp10 = MIDPUtil_getInstance();
                return jtemp10.createPlayerFromInputStream(inputStream, jtemp11.MIME_AUDIO_WAV.getName());
            }
        } else {
            return (NoPlayer_jclinit(), NoPlayer_NO_PLAYER);
        }
}

// synchronized
void AllBinaryMediaManager_playTone(int frequency, int time, int volume)
{
      Features jtemp12;
      GameFeatureFactory jtemp13;
        jtemp13 = GameFeatureFactory_getInstance();
        jtemp12 = Features_getInstance();
        if (jtemp12.isFeature(jtemp13.SOUND)) {
            Manager_playTone_3_intintint(frequency, time, volume);
        }
}


