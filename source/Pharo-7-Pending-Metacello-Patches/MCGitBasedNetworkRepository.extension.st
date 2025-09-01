Extension { #name : 'MCGitBasedNetworkRepository' }

{ #category : '*Pharo-7-Pending-Metacello-Patches' }
MCGitBasedNetworkRepository >> httpUrl [

	^ self httpsUrl copyReplaceAll: 'https://' with: 'http://'
]

{ #category : '*Pharo-7-Pending-Metacello-Patches' }
MCGitBasedNetworkRepository >> httpsUrl [

	^ self subclassResponsibility
]

{ #category : '*Pharo-7-Pending-Metacello-Patches' }
MCGitBasedNetworkRepository >> mercap [

  | originalURL |
  originalURL := self httpsUrl.
  ^ ( originalURL includesSubstring: 'github.com' )
      ifTrue: [ originalURL ]
      ifFalse: [ originalURL copyReplaceAll: 'https://' with: 'http://' ]
]
