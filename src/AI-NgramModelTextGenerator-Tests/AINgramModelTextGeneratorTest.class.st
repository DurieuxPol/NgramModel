Class {
	#name : 'AINgramModelTextGeneratorTest',
	#superclass : 'TestCase',
	#category : 'AI-NgramModelTextGenerator-Tests',
	#package : 'AI-NgramModelTextGenerator-Tests'
}

{ #category : 'tests' }
AINgramModelTextGeneratorTest >> testGenerateFromFile [

	| file lipsum model generator text |
	file := 'pharo-local/iceberg/pharo-ai/NgramModel/Corpora/lipsum.txt'
		        asFileReference.
	lipsum := file contents.
	model := AINgramModel order: 2.
	model trainOnSentence: lipsum.
	generator := AINgramModelTextGenerator new model: model.
	text := generator generateTextOfSize: 20.

	self assert: text substrings size equals: 20
]

{ #category : 'tests' }
AINgramModelTextGeneratorTest >> testNextWord [

	| model tokens generator |
	model := AINgramModel order: 2.
	tokens := #( #( lorem ipsum dolor sit amet )
	             #( lorem ipsum sit ) ).
	model trainOn: tokens.
	generator := AINgramModelTextGenerator new model: model.
	self assert: generator nextWord equals: 'lorem'.
	self assert: generator nextWord equals: 'ipsum'
]
