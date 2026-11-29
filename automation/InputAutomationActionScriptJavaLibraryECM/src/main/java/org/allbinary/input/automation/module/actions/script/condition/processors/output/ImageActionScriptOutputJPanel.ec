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
// package org.allbinary.input.automation.module.actions.script.condition.processors.output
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
import "ImageActionScriptOutputInterface"
import "ImageTypes"
import "BasicArrayList"
import "InputImageType"
import "DefaultListModel"
import "JDialog"
import "JLabel"
import "JButton"
import "JCheckBox"
import "JScrollPane"
import "JList"
import "Dimension"
import "ActionListener"
import "ActionEvent"
import "BorderFactory"
import "Insets"
import "AbstractListModel"
import "GroupLayout"
import "LayoutStyle"

public class ImageActionScriptOutputJPanel : JPanel
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject capturedImageActionScriptOutputInterface;
   JButton capturedImageActionJButton;
   JDialog capturedImageActionJDialog;
   JCheckBox displayJCheckBox;
   JList itemTypesJList;
   JLabel jLabel1;
   JScrollPane jScrollPane1;
   JButton okJButton;
   JCheckBox saveJCheckBox;
   JLabel titleJLabel;

   void jfields_ImageActionScriptOutputJPanel()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   ImageActionScriptOutputJPanel jinit_ImageActionScriptOutputJPanel_1(JObject capturedImageActionScriptOutputInterface)
   {
      jinit_JPanel_0();
      jfields_ImageActionScriptOutputJPanel();
      {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
        this.capturedImageActionScriptOutputInterface = capturedImageActionScriptOutputInterface;
        this.set_();
      }
      return this;
   }
   void set_()
   {
      int jtemp1;
        ImageTypes imageTypes;
        BasicArrayList vector;
        int * selectedArray;
        int size;
        this.setImageTypeJlistModel();
        imageTypes = ((ImageTypes)((void * (*)(void *))JR_method(this.capturedImageActionScriptOutputInterface, "getImageTypes"))(this.capturedImageActionScriptOutputInterface));
        vector = imageTypes.getVector();
        selectedArray = ((int *) JR_newArray(sizeof(int), vector.size()));
        size = vector.size();
        { int index; for (index = 0; index < size; index++) {
            InputImageType imageType;
            imageType = ((InputImageType)(vector.get_(index)));
            jtemp1 = index; index++;
            selectedArray[jtemp1] = imageType.getIndex();
        } }
        this.itemTypesJList.setSelectedIndices(selectedArray);
        if (((bool (*)(void *))JR_method(this.capturedImageActionScriptOutputInterface, "isSaved"))(this.capturedImageActionScriptOutputInterface)) {
            this.saveJCheckBox.setSelected(true);
        }
        if (((bool (*)(void *))JR_method(this.capturedImageActionScriptOutputInterface, "isSaved"))(this.capturedImageActionScriptOutputInterface)) {
            this.displayJCheckBox.setSelected(true);
        }
        ((void (*)(void *))JR_method(this.capturedImageActionScriptOutputInterface, "log"))(this.capturedImageActionScriptOutputInterface);
   }
   void update()
   {
        JObject * anyType;
        ImageTypes imageTypes;
        anyType = this.itemTypesJList.getSelectedValues();
        imageTypes = ImageTypes_valueOf(anyType);
        ((void (*)(void *, void *))JR_method(this.capturedImageActionScriptOutputInterface, "setImageTypes"))(this.capturedImageActionScriptOutputInterface, imageTypes);
        if (this.saveJCheckBox.isSelected()) {
            ((void (*)(void *, bool))JR_method(this.capturedImageActionScriptOutputInterface, "setSaved"))(this.capturedImageActionScriptOutputInterface, true);
        } else {
            ((void (*)(void *, bool))JR_method(this.capturedImageActionScriptOutputInterface, "setSaved"))(this.capturedImageActionScriptOutputInterface, false);
        }
        if (this.displayJCheckBox.isSelected()) {
            ((void (*)(void *, bool))JR_method(this.capturedImageActionScriptOutputInterface, "setDisplay"))(this.capturedImageActionScriptOutputInterface, true);
        } else {
            ((void (*)(void *, bool))JR_method(this.capturedImageActionScriptOutputInterface, "setDisplay"))(this.capturedImageActionScriptOutputInterface, false);
        }
        ((void (*)(void *))JR_method(this.capturedImageActionScriptOutputInterface, "log"))(this.capturedImageActionScriptOutputInterface);
   }
   void setImageTypeJlistModel()
   {
        DefaultListModel defaultListModel;
        BasicArrayList vector;
        int size;
        defaultListModel = (DefaultListModel { }).jinit_DefaultListModel_0();
        vector = InputImageType_getAllAsVector();
        size = vector.size();
        { int index; for (index = 0; index < size; index++) {
            InputImageType imageType;
            imageType = ((InputImageType)(vector.get_(index)));
            defaultListModel.addElement(imageType.getName());
        } }
        this.itemTypesJList.setModel(defaultListModel);
   }
   virtual JDialog getCapturedImageActionJDialog()
   {
        return this.capturedImageActionJDialog;
   }
   virtual void setCapturedImageActionJDialog(JDialog capturedImageActionJDialog)
   {
        this.capturedImageActionJDialog = capturedImageActionJDialog;
   }
   void initComponents()
   {
        GroupLayout capturedImageActionJDialogLayout;
        GroupLayout layout;
        this.capturedImageActionJDialog = (JDialog { }).jinit_JDialog_0();
        this.titleJLabel = (JLabel { }).jinit_JLabel_0();
        this.okJButton = (JButton { }).jinit_JButton_0();
        this.saveJCheckBox = (JCheckBox { }).jinit_JCheckBox_0();
        this.displayJCheckBox = (JCheckBox { }).jinit_JCheckBox_0();
        this.jScrollPane1 = (JScrollPane { }).jinit_JScrollPane_0();
        this.itemTypesJList = (JList { }).jinit_JList_0();
        this.capturedImageActionJButton = (JButton { }).jinit_JButton_0();
        this.jLabel1 = (JLabel { }).jinit_JLabel_0();
        this.capturedImageActionJDialog.setMinimumSize((Dimension { }).jinit_Dimension_2(250, 250));
        this.titleJLabel.setText(JR_lit("Image Output Options"));
        this.okJButton.setText(JR_lit("OK"));
        this.okJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.saveJCheckBox.setText(JR_lit("Save To File"));
        this.saveJCheckBox.setBorder(BorderFactory_createEmptyBorder(0, 0, 0, 0));
        this.saveJCheckBox.setMargin((Insets { }).jinit_Insets_4(0, 0, 0, 0));
        this.displayJCheckBox.setText(JR_lit("Display"));
        this.displayJCheckBox.setBorder(BorderFactory_createEmptyBorder(0, 0, 0, 0));
        this.displayJCheckBox.setMargin((Insets { }).jinit_Insets_4(0, 0, 0, 0));
        this.displayJCheckBox.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.itemTypesJList.setModel(null /* Java anonymous class of AbstractListModel: not converted */);
        this.jScrollPane1.setViewportView(this.itemTypesJList);
        capturedImageActionJDialogLayout = (GroupLayout { }).jinit_GroupLayout_1(this.capturedImageActionJDialog.getContentPane());
        
        this.capturedImageActionJDialog.getContentPane().setLayout(capturedImageActionJDialogLayout);
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        capturedImageActionJDialogLayout.setHorizontalGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addGap(61, 61, 61).addComponent(this.titleJLabel)).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addContainerGap().addGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addComponent(this.displayJCheckBox).addComponent(this.saveJCheckBox, GroupLayout_Alignment.TRAILING)).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addGap(84, 84, 84).addComponent(this.okJButton)))).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(this.jScrollPane1, GroupLayout_DEFAULT_SIZE, 216, (Short_jclinit(), Short_MAX_VALUE)))).addContainerGap()));
        
        
        
        
        
        
        
        
        
        
        
        capturedImageActionJDialogLayout.setVerticalGroup(capturedImageActionJDialogLayout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(capturedImageActionJDialogLayout.createSequentialGroup().addComponent(this.titleJLabel).addGap(5, 5, 5).addComponent(this.jScrollPane1, GroupLayout_DEFAULT_SIZE, 105, (Short_jclinit(), Short_MAX_VALUE)).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.saveJCheckBox).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.displayJCheckBox).addGap(9, 9, 9).addComponent(this.okJButton).addContainerGap()));
        this.setMinimumSize((Dimension { }).jinit_Dimension_2(100, 0));
        this.capturedImageActionJButton.setText(JR_lit("Edit"));
        this.capturedImageActionJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.jLabel1.setText(JR_lit("Capture Image:"));
        layout = (GroupLayout { }).jinit_GroupLayout_1(this);
        this.setLayout(layout);
        
        
        
        
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED, GroupLayout_DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.capturedImageActionJButton)));
        
        
        
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.capturedImageActionJButton)));
   }
   void displayJCheckBoxActionPerformed(ActionEvent evt)
   {
   }
   void okJButtonActionPerformed(ActionEvent evt)
   {
      JDialog jtemp39;
        this.update();
        jtemp39 = this.getCapturedImageActionJDialog();
        jtemp39.setVisible(false);
   }
   void capturedImageActionJButtonActionPerformed(ActionEvent evt)
   {
      JDialog jtemp40;
        jtemp40 = this.getCapturedImageActionJDialog();
        jtemp40.setVisible(true);
   }
};


void ImageActionScriptOutputJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


