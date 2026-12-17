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
import "Manager"
import "Features"
import "GameFeatureFactory"
import "NoPlayer"
import "ResourceUtil"
import "InputStream"
import "BufferedInputStream"
import "PCClipWavPlayer"
import "ByteArrayInputStream"
import "NullUtil"
import "AudioContentTypeDataFactory"
import "Player"
import "MediaException"
import "IOException"

//J2SEMediaMIDPMinimalJavaLibrary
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
JString AllBinaryMediaManager_CREATE_PLAYER;

void AllBinaryMediaManager_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AllBinaryMediaManager_THIS = JR_lit("AllBinaryMediaManagerPC");
   
   AllBinaryMediaManager_CREATE_PLAYER = JR_lit("createPlayer");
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
      ResourceUtil jtemp8;
      NullUtil jtemp9;
      AudioContentTypeDataFactory jtemp10;
        if (resource != null && (Manager_jclinit(), Manager_TONE_DEVICE_LOCATOR) != null && resource.startsWith_1((Manager_jclinit(), Manager_TONE_DEVICE_LOCATOR))) {
            jtemp9 = NullUtil_getInstance();
            jtemp10 = AudioContentTypeDataFactory_getInstance();
            return AllBinaryMediaManager_createPlayerFromInputStream((ByteArrayInputStream { }).jinit_ByteArrayInputStream_1((void *)(jtemp9.NULL_BYTE_ARRAY)), jtemp10.MIME_AUDIO_TONE.getName());
        } else if (jtemp6.isFeature(jtemp7.SOUND)) {
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                InputStream inputStream;
                BufferedInputStream bufferedInputStream;
                jtemp8 = ResourceUtil_getInstance();
                inputStream = jtemp8.getResourceAsStream(resource);
                bufferedInputStream = (BufferedInputStream { }).jinit_BufferedInputStream_1(inputStream);
                { JObject jreturnValue = (PCClipWavPlayer { }).jinit_PCClipWavPlayer_1(bufferedInputStream); JR_pop(&jtry1); return jreturnValue; }
                JR_pop(&jtry1);
                } else {
                Throwable jcaught1 = jtry1.exception;
                if (JR_isA(jcaught1, class(Exception))) {
                Exception e = (Exception)jcaught1;
                LogUtil logUtil;
                CommonStrings commonString;
                logUtil = LogUtil_getInstance();
                commonString = CommonStrings_getInstance();
                logUtil.put(commonString.EXCEPTION, (AllBinaryMediaManager_jclinit(), AllBinaryMediaManager_THIS), (AllBinaryMediaManager_jclinit(), AllBinaryMediaManager_CREATE_PLAYER), e);
                return (NoPlayer_jclinit(), NoPlayer_NO_PLAYER);
                }
                else jrethrow1 = jcaught1;
                }
                if (jrethrow1 != null) JR_throw(jrethrow1);
            }
        } else {
            return (NoPlayer_jclinit(), NoPlayer_NO_PLAYER);
        }
}

JObject AllBinaryMediaManager_createPlayerFromInputStream(InputStream stream, JString type)
{
        JR_throw((MediaException { }).jinit_MediaException_1(JR_lit("No Impl")));
}

// synchronized
void AllBinaryMediaManager_playTone(int frequency, int time, int volume)
{
        JR_throw((MediaException { }).jinit_MediaException_1(JR_lit("No Impl")));
}

bool AllBinaryMediaManager_isInitialized()
{
        return true;
}


