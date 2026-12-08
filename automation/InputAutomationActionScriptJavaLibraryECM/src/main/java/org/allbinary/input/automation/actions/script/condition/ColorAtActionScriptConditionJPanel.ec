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
// package org.allbinary.input.automation.actions.script.condition
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JPanel"
import "LogUtil"
import "CommonStrings"
import "ColorAtActionScriptConditionInterface"
import "ColorRangeInterface"
import "StringValidationUtil"
import "JTextField"
import "JLabel"
import "JDialog"
import "JButton"
import "Dimension"
import "ActionListener"
import "ActionEvent"
import "GroupLayout"
import "LayoutStyle"

public class ColorAtActionScriptConditionJPanel : JPanel
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject colorAtActionScriptConditionInterface;
   JLabel blueJLabel;
   JButton colorAtActionJButton;
   JDialog colorAtActionJDialog;
   JTextField colorAtXJTextField;
   JTextField colorAtYJTextField;
   JLabel colorRangeJLabel;
   JLabel greenJLabel;
   JLabel jLabel1;
   JLabel locationJLabel;
   JTextField maxBlueJTextField;
   JTextField maxGreenJTextField;
   JLabel maxJLabel;
   JTextField maxRedJTextField;
   JTextField minBlueJTextField;
   JTextField minGreenJTextField;
   JLabel minJLabel;
   JTextField minRedJTextField;
   JButton okJButton;
   JLabel redJLabel;
   JLabel titleJLabel;
   JLabel xJLabel;
   JLabel yJLabel;

   void jfields_ColorAtActionScriptConditionJPanel()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   ColorAtActionScriptConditionJPanel jinit_ColorAtActionScriptConditionJPanel_1(JObject colorAtActionScriptConditionInterface)
   {
      jinit_JPanel_0();
      jfields_ColorAtActionScriptConditionJPanel();
      {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
        this.colorAtActionScriptConditionInterface = colorAtActionScriptConditionInterface;
        this.set_();
      }
      return this;
   }
   void set_()
   {
      JTextField jtemp1;
      JTextField jtemp2;
      JTextField jtemp3;
      JTextField jtemp4;
      JTextField jtemp5;
      JTextField jtemp6;
      JTextField jtemp7;
      Point jtemp8;
      JTextField jtemp9;
      Point jtemp10;
        JObject colorRangeInterface;
        colorRangeInterface = ((JObject)((void * (*)(void *))JR_method(this.colorAtActionScriptConditionInterface, "getColorRangeInterface"))(this.colorAtActionScriptConditionInterface));
        jtemp1 = this.getMinRedJTextField();
        jtemp1.setText(JR_ofInt(((int (*)(void *))JR_method(colorRangeInterface, "getMinRed"))(colorRangeInterface)));
        jtemp2 = this.getMaxRedJTextField();
        jtemp2.setText(JR_ofInt(((int (*)(void *))JR_method(colorRangeInterface, "getMaxRed"))(colorRangeInterface)));
        jtemp3 = this.getMinGreenJTextField();
        jtemp3.setText(JR_ofInt(((int (*)(void *))JR_method(colorRangeInterface, "getMinGreen"))(colorRangeInterface)));
        jtemp4 = this.getMaxGreenJTextField();
        jtemp4.setText(JR_ofInt(((int (*)(void *))JR_method(colorRangeInterface, "getMaxGreen"))(colorRangeInterface)));
        jtemp5 = this.getMinBlueJTextField();
        jtemp5.setText(JR_ofInt(((int (*)(void *))JR_method(colorRangeInterface, "getMinBlue"))(colorRangeInterface)));
        jtemp6 = this.getMaxBlueJTextField();
        jtemp6.setText(JR_ofInt(((int (*)(void *))JR_method(colorRangeInterface, "getMaxBlue"))(colorRangeInterface)));
        jtemp8 = ((Point)((void * (*)(void *))JR_method(this.colorAtActionScriptConditionInterface, "getPoint"))(this.colorAtActionScriptConditionInterface));
        jtemp7 = this.getColorAtXJTextField();
        jtemp7.setText(JR_ofInt(jtemp8.x));
        jtemp10 = ((Point)((void * (*)(void *))JR_method(this.colorAtActionScriptConditionInterface, "getPoint"))(this.colorAtActionScriptConditionInterface));
        jtemp9 = this.getColorAtYJTextField();
        jtemp9.setText(JR_ofInt(jtemp10.y));
        ((void (*)(void *))JR_method(this.colorAtActionScriptConditionInterface, "log"))(this.colorAtActionScriptConditionInterface);
   }
   void update()
   {
      Integer jtemp11;
      JTextField jtemp12;
      Integer jtemp13;
      JTextField jtemp14;
      Integer jtemp15;
      JTextField jtemp16;
      Integer jtemp17;
      JTextField jtemp18;
      Integer jtemp19;
      JTextField jtemp20;
      Integer jtemp21;
      JTextField jtemp22;
      JTextField jtemp23;
      StringValidationUtil jtemp24;
      StringValidationUtil jtemp25;
      Point jtemp26;
      JTextField jtemp27;
      StringValidationUtil jtemp28;
      StringValidationUtil jtemp29;
      Point jtemp30;
        JObject colorRangeInterface;
        JString xString;
        JString yString;
        colorRangeInterface = ((JObject)((void * (*)(void *))JR_method(this.colorAtActionScriptConditionInterface, "getColorRangeInterface"))(this.colorAtActionScriptConditionInterface));
        jtemp12 = this.getMinRedJTextField();
        jtemp11 = Integer_valueOfString(jtemp12.getText());
        ((void (*)(void *, int))JR_method(colorRangeInterface, "setMinRed"))(colorRangeInterface, jtemp11.intValue());
        jtemp14 = this.getMaxRedJTextField();
        jtemp13 = Integer_valueOfString(jtemp14.getText());
        ((void (*)(void *, int))JR_method(colorRangeInterface, "setMaxRed"))(colorRangeInterface, jtemp13.intValue());
        jtemp16 = this.getMinGreenJTextField();
        jtemp15 = Integer_valueOfString(jtemp16.getText());
        ((void (*)(void *, int))JR_method(colorRangeInterface, "setMinGreen"))(colorRangeInterface, jtemp15.intValue());
        jtemp18 = this.getMaxGreenJTextField();
        jtemp17 = Integer_valueOfString(jtemp18.getText());
        ((void (*)(void *, int))JR_method(colorRangeInterface, "setMaxGreen"))(colorRangeInterface, jtemp17.intValue());
        jtemp20 = this.getMinBlueJTextField();
        jtemp19 = Integer_valueOfString(jtemp20.getText());
        ((void (*)(void *, int))JR_method(colorRangeInterface, "setMinBlue"))(colorRangeInterface, jtemp19.intValue());
        jtemp22 = this.getMaxBlueJTextField();
        jtemp21 = Integer_valueOfString(jtemp22.getText());
        ((void (*)(void *, int))JR_method(colorRangeInterface, "setMaxBlue"))(colorRangeInterface, jtemp21.intValue());
        jtemp23 = this.getColorAtXJTextField();
        xString = jtemp23.getText();
        jtemp24 = StringValidationUtil_getInstance();
        jtemp25 = StringValidationUtil_getInstance();
        if (!jtemp24.isEmpty(xString) && jtemp25.isNumber(xString)) {
            jtemp26 = ((Point)((void * (*)(void *))JR_method(this.colorAtActionScriptConditionInterface, "getPoint"))(this.colorAtActionScriptConditionInterface));
            jtemp26.x = Integer_parseInt(xString);
        }
        jtemp27 = this.getColorAtYJTextField();
        yString = jtemp27.getText();
        jtemp28 = StringValidationUtil_getInstance();
        jtemp29 = StringValidationUtil_getInstance();
        if (!jtemp28.isEmpty(yString) && jtemp29.isNumber(yString)) {
            jtemp30 = ((Point)((void * (*)(void *))JR_method(this.colorAtActionScriptConditionInterface, "getPoint"))(this.colorAtActionScriptConditionInterface));
            jtemp30.y = Integer_parseInt(xString);
        }
        ((void (*)(void *))JR_method(this.colorAtActionScriptConditionInterface, "log"))(this.colorAtActionScriptConditionInterface);
   }
   virtual JTextField getColorAtXJTextField()
   {
        return this.colorAtXJTextField;
   }
   virtual void setColorAtXJTextField(JTextField colorAtXJTextField)
   {
        this.colorAtXJTextField = colorAtXJTextField;
   }
   virtual JTextField getColorAtYJTextField()
   {
        return this.colorAtYJTextField;
   }
   virtual void setColorAtYJTextField(JTextField colorAtYJTextField)
   {
        this.colorAtYJTextField = colorAtYJTextField;
   }
   virtual JTextField getMaxBlueJTextField()
   {
        return this.maxBlueJTextField;
   }
   virtual void setMaxBlueJTextField(JTextField maxBlueJTextField)
   {
        this.maxBlueJTextField = maxBlueJTextField;
   }
   virtual JTextField getMaxGreenJTextField()
   {
        return this.maxGreenJTextField;
   }
   virtual void setMaxGreenJTextField(JTextField maxGreenJTextField)
   {
        this.maxGreenJTextField = maxGreenJTextField;
   }
   virtual JTextField getMaxRedJTextField()
   {
        return this.maxRedJTextField;
   }
   virtual void setMaxRedJTextField(JTextField maxRedJTextField)
   {
        this.maxRedJTextField = maxRedJTextField;
   }
   virtual JTextField getMinBlueJTextField()
   {
        return this.minBlueJTextField;
   }
   virtual void setMinBlueJTextField(JTextField minBlueJTextField)
   {
        this.minBlueJTextField = minBlueJTextField;
   }
   virtual JTextField getMinGreenJTextField()
   {
        return this.minGreenJTextField;
   }
   virtual void setMinGreenJTextField(JTextField minGreenJTextField)
   {
        this.minGreenJTextField = minGreenJTextField;
   }
   virtual JTextField getMinRedJTextField()
   {
        return this.minRedJTextField;
   }
   virtual void setMinRedJTextField(JTextField minRedJTextField)
   {
        this.minRedJTextField = minRedJTextField;
   }
   virtual JLabel getYJLabel()
   {
        return this.yJLabel;
   }
   virtual void setYJLabel(JLabel yJLabel)
   {
        this.yJLabel = yJLabel;
   }
   virtual JDialog getColorAtActionJDialog()
   {
        return this.colorAtActionJDialog;
   }
   virtual void setColorAtActionJDialog(JDialog colorAtActionJDialog)
   {
        this.colorAtActionJDialog = colorAtActionJDialog;
   }
   void initComponents()
   {
        GroupLayout colorAtActionJDialogLayout;
        GroupLayout layout;
        this.colorAtActionJDialog = (JDialog { }).jinit_JDialog_0();
        this.titleJLabel = (JLabel { }).jinit_JLabel_0();
        this.locationJLabel = (JLabel { }).jinit_JLabel_0();
        this.colorAtXJTextField = (JTextField { }).jinit_JTextField_0();
        this.xJLabel = (JLabel { }).jinit_JLabel_0();
        this.yJLabel = (JLabel { }).jinit_JLabel_0();
        this.colorAtYJTextField = (JTextField { }).jinit_JTextField_0();
        this.colorRangeJLabel = (JLabel { }).jinit_JLabel_0();
        this.redJLabel = (JLabel { }).jinit_JLabel_0();
        this.minJLabel = (JLabel { }).jinit_JLabel_0();
        this.maxJLabel = (JLabel { }).jinit_JLabel_0();
        this.greenJLabel = (JLabel { }).jinit_JLabel_0();
        this.blueJLabel = (JLabel { }).jinit_JLabel_0();
        this.minRedJTextField = (JTextField { }).jinit_JTextField_0();
        this.maxRedJTextField = (JTextField { }).jinit_JTextField_0();
        this.maxGreenJTextField = (JTextField { }).jinit_JTextField_0();
        this.minBlueJTextField = (JTextField { }).jinit_JTextField_0();
        this.maxBlueJTextField = (JTextField { }).jinit_JTextField_0();
        this.okJButton = (JButton { }).jinit_JButton_0();
        this.minGreenJTextField = (JTextField { }).jinit_JTextField_0();
        this.colorAtActionJButton = (JButton { }).jinit_JButton_0();
        this.jLabel1 = (JLabel { }).jinit_JLabel_0();
        this.colorAtActionJDialog.setMinimumSize((Dimension { }).jinit_Dimension_2(350, 250));
        this.titleJLabel.setText(JR_lit("              Color At Action Options            "));
        this.locationJLabel.setText(JR_lit("Location:"));
        this.xJLabel.setText(JR_lit("X:"));
        this.yJLabel.setText(JR_lit("Y:"));
        this.colorRangeJLabel.setText(JR_lit("Color Range"));
        this.redJLabel.setText(JR_lit("Red:"));
        this.minJLabel.setText(JR_lit("Minimum"));
        this.maxJLabel.setText(JR_lit("Maximum"));
        this.greenJLabel.setText(JR_lit("Green:"));
        this.blueJLabel.setText(JR_lit("Blue:"));
        this.okJButton.setText(JR_lit("OK"));
        this.okJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        colorAtActionJDialogLayout = (GroupLayout { }).jinit_GroupLayout_1(this.colorAtActionJDialog.getContentPane());
        
        this.colorAtActionJDialog.getContentPane().setLayout(colorAtActionJDialogLayout);
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        colorAtActionJDialogLayout.setHorizontalGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addContainerGap().addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.TRAILING).addComponent(this.okJButton).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING, false).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.blueJLabel).addComponent(this.greenJLabel).addComponent(this.redJLabel).addComponent(this.colorRangeJLabel)).addGap(29, 29, 29)).addGroup(GroupLayout_Alignment.TRAILING, colorAtActionJDialogLayout.createSequentialGroup().addComponent(this.locationJLabel).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED, GroupLayout_DEFAULT_SIZE, Short_MAX_VALUE).addComponent(this.xJLabel).addGap(18, 18, 18))).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.minBlueJTextField, GroupLayout_DEFAULT_SIZE, 40, Short_MAX_VALUE).addComponent(this.minGreenJTextField, GroupLayout_DEFAULT_SIZE, 40, Short_MAX_VALUE).addComponent(this.minJLabel, GroupLayout_Alignment.TRAILING, GroupLayout_DEFAULT_SIZE, GroupLayout_DEFAULT_SIZE, Short_MAX_VALUE).addComponent(this.minRedJTextField, GroupLayout_DEFAULT_SIZE, 40, Short_MAX_VALUE).addComponent(this.colorAtXJTextField, GroupLayout_DEFAULT_SIZE, 40, Short_MAX_VALUE)).addGap(16, 16, 16))).addGap(6, 6, 6).addComponent(this.yJLabel).addGap(24, 24, 24).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.TRAILING).addComponent(this.maxJLabel, GroupLayout_Alignment.LEADING, GroupLayout_DEFAULT_SIZE, GroupLayout_DEFAULT_SIZE, Short_MAX_VALUE).addGroup(GroupLayout_Alignment.LEADING, colorAtActionJDialogLayout.createSequentialGroup().addGap(1, 1, 1).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING, false).addComponent(this.maxBlueJTextField, GroupLayout_Alignment.TRAILING).addComponent(this.maxRedJTextField, GroupLayout_Alignment.TRAILING, GroupLayout_DEFAULT_SIZE, 43, Short_MAX_VALUE).addComponent(this.maxGreenJTextField, GroupLayout_Alignment.TRAILING, GroupLayout_PREFERRED_SIZE, 43, GroupLayout_PREFERRED_SIZE))).addComponent(this.colorAtYJTextField, GroupLayout_Alignment.LEADING, GroupLayout_DEFAULT_SIZE, 44, Short_MAX_VALUE)).addGap(22, 22, 22)).addGroup(GroupLayout_Alignment.TRAILING, colorAtActionJDialogLayout.createSequentialGroup().addComponent(this.titleJLabel).addGap(33, 33, 33)))));
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        colorAtActionJDialogLayout.setVerticalGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(this.titleJLabel).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGap(15, 15, 15).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.xJLabel).addComponent(this.locationJLabel).addComponent(this.colorAtXJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addComponent(this.yJLabel)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.minJLabel).addComponent(this.colorRangeJLabel)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.minRedJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addComponent(this.redJLabel)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.greenJLabel).addComponent(this.minGreenJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addGroup(colorAtActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.blueJLabel).addComponent(this.minBlueJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED, 17, Short_MAX_VALUE).addComponent(this.okJButton)).addGroup(colorAtActionJDialogLayout.createSequentialGroup().addGap(14, 14, 14).addComponent(this.colorAtYJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.maxJLabel).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.maxRedJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.maxGreenJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.maxBlueJTextField, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE))).addContainerGap()));
        this.setPreferredSize((Dimension { }).jinit_Dimension_2(100, 0));
        this.colorAtActionJButton.setText(JR_lit("Edit"));
        this.colorAtActionJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel1.setText(JR_lit("Color At:"));
        layout = (GroupLayout { }).jinit_GroupLayout_1(this);
        this.setLayout(layout);
        
        
        
        
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED, 15, Short_MAX_VALUE).addComponent(this.colorAtActionJButton)));
        
        
        
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.colorAtActionJButton)));
   }
   void okJButtonActionPerformed(ActionEvent evt)
   {
      JDialog jtemp124;
        this.update();
        jtemp124 = this.getColorAtActionJDialog();
        jtemp124.setVisible(false);
   }
   void colorAtActionJButtonActionPerformed(ActionEvent evt)
   {
      JDialog jtemp125;
        jtemp125 = this.getColorAtActionJDialog();
        jtemp125.setVisible(true);
   }
};


void ColorAtActionScriptConditionJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


