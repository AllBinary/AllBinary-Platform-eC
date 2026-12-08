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
import "TsUtil"
import "Sounds"
import "SoundsFactoryInterface"
import "Sound"
import "Player"
import "AndroidMediaPlayerWrapper"
import "PlayerComposite"
import "MediaPlayerUtil"
import "Features"
import "GameFeatureFactory"
import "NoPlayer"
import "CommonLabels"
import "MediaException"
import "InputStream"
import "IOException"

//AndroidMediaMIDPLibrary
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
int AllBinaryMediaManager_mostUsedTotal = 0;

void AllBinaryMediaManager_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AllBinaryMediaManager_THIS = JR_lit("AllBinaryMediaManagerAndroid");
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
      TsUtil jtemp2;
      Sounds jtemp3;
        LogUtil logUtil;
        CommonStrings commonString;
        logUtil = LogUtil_getInstance();
        commonString = CommonStrings_getInstance();
        logUtil.putF(commonString.START, (AllBinaryMediaManager_jclinit(), AllBinaryMediaManager_THIS), commonString.INIT);
        AllBinaryMediaManager_shutdown(soundsFactoryInterface);
        jtemp1 = ProgressCanvasFactory_getInstance();
        jtemp1.addNormalPortion(50, JR_lit("Media Manager"));
        jtemp2 = TsUtil_getInstance();
        jtemp2.gc();
        jtemp3 = (Sounds { }).jinit_Sounds_1(soundsFactoryInterface);
        jtemp3.init();
        logUtil.putF(commonString.END, (AllBinaryMediaManager_jclinit(), AllBinaryMediaManager_THIS), commonString.INIT);
}

void AllBinaryMediaManager_shutdown(JObject soundsFactoryInterface)
{
      Sounds jtemp4;
      Sound jtemp5;
      MediaPlayerUtil jtemp7;
      Sounds jtemp8;
      TsUtil jtemp9;
        LogUtil logUtil;
        CommonStrings commonString;
        logUtil = LogUtil_getInstance();
        commonString = CommonStrings_getInstance();
        logUtil.putF(commonString.START, (AllBinaryMediaManager_jclinit(), AllBinaryMediaManager_THIS), JR_lit("shutdown"));
        if (((bool (*)(void *))JR_method(soundsFactoryInterface, "isInitialized"))(soundsFactoryInterface)) {
            Sound * soundInterfaceArray;
            JObject player;
            JObject player2;
            AndroidMediaPlayerWrapper androidMediaPlayerWrapper;
            jtemp4 = (Sounds { }).jinit_Sounds_1(soundsFactoryInterface);
            jtemp4.stopAll();
            soundInterfaceArray = ((Sound *)((void * (*)(void *))JR_method(soundsFactoryInterface, "getSoundInterfaceArray"))(soundsFactoryInterface));
            player = null;
            player2 = null;
            androidMediaPlayerWrapper = null;
            { int i; for (i = 0; i < JR_len(soundInterfaceArray); i++) {
                if (soundInterfaceArray[i] != null) {
                    jtemp5 = soundInterfaceArray[i];
                    player = jtemp5.getPlayerP();
                    if (player != null) {
                        player2 = (((PlayerComposite)(player))).getPlayerP();
                        if (JR_isA(player2, class(AndroidMediaPlayerWrapper))) {
                            androidMediaPlayerWrapper = ((AndroidMediaPlayerWrapper)(player2));
                            jtemp7 = MediaPlayerUtil_getInstance();
                            jtemp7.waitForMediaPlayer(androidMediaPlayerWrapper.getMediaPlayer());
                        } else {
                            
                            JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Unknown Property Player: ")), JR_ofString(JR_getClass(player).getName()))));
                        }
                    }
                }
            } }
            jtemp8 = (Sounds { }).jinit_Sounds_1(soundsFactoryInterface);
            jtemp8.closeAll();
            jtemp9 = TsUtil_getInstance();
            jtemp9.gc();
            ((void (*)(void *, bool))JR_method(soundsFactoryInterface, "setInitialized"))(soundsFactoryInterface, false);
            AllBinaryMediaManager_mostUsedTotal = 0;
        }
        logUtil.putF(commonString.START, (AllBinaryMediaManager_jclinit(), AllBinaryMediaManager_THIS), JR_lit("shutdown"));
}

JObject AllBinaryMediaManager_createPlayer(JString resource)
{
      Features jtemp10;
      GameFeatureFactory jtemp11;
      CommonLabels jtemp12;
        LogUtil logUtil;
        AllBinaryMediaManager_mostUsedTotal++;
        logUtil = LogUtil_getInstance();
        jtemp11 = GameFeatureFactory_getInstance();
        jtemp10 = Features_getInstance();
        if (jtemp10.isFeature(jtemp11.SOUND)) {
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                { JObject jreturnValue = (AndroidMediaPlayerWrapper { }).jinit_AndroidMediaPlayerWrapper_1(resource); JR_pop(&jtry1); return jreturnValue; }
                JR_pop(&jtry1);
                } else {
                Throwable jcaught1 = jtry1.exception;
                if (JR_isA(jcaught1, class(Exception))) {
                Exception e = (Exception)jcaught1;
                jtemp12 = CommonLabels_getInstance();
                logUtil.put(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Could not create AndroidMediaPlayerWrapper using NoPlayer at ")), JR_ofString(jtemp12.TOTAL_LABEL))), JR_ofInt(AllBinaryMediaManager_mostUsedTotal)), (AllBinaryMediaManager_jclinit(), AllBinaryMediaManager_THIS), JR_lit("createPlayer"), e);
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
        JR_throw((MediaException { }).jinit_MediaException_1(JR_lit("No Input Stream Player")));
}

// synchronized
void AllBinaryMediaManager_playTone(int frequency, int time, int volume)
{
        JR_throw((MediaException { }).jinit_MediaException_1(JR_lit("No Tone Player")));
}

bool AllBinaryMediaManager_isInitialized()
{
        return true;
}


